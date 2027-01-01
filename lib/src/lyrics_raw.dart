import 'dart:convert';

import 'package:antlr4/antlr4.dart';

import 'lyrics.dart';
import 'metadata_key.dart';
import 'generated/SrtParser.dart' as srt;
import 'generated/VttParser.dart' as vtt;
import 'generated/AssParser.dart' as ass;

/// A physical source record may have multiple kinds, for example a QRC XML
/// envelope and a lyric on the same physical line.
enum RawLyricsRecordKind {
  blank,
  metadata,
  lyric,
  cueIdentifier,
  cueTiming,
  cueText,
  header,
  comment,
  style,
  region,
  section,
  formatDeclaration,
  dialogue,
  envelope,
  unknown,
}

enum RawLyricsEditError { invalidLine, invalidReplacement, unsafePlainText }

class RawLyricsEditException implements Exception {
  final RawLyricsEditError code;
  final int line;
  final String message;

  const RawLyricsEditException(this.code, this.line, this.message);

  @override
  String toString() => 'RawLyricsEditException($code, line $line): $message';
}

/// Exact physical record, including its optional original line terminator.
/// Offsets are zero-based UTF-16 code-unit offsets into document.source:
/// [startOffset, contentEndOffset) is body; [startOffset, endOffset) is raw.
/// Parser entries retain their own original 1-based lines and Unicode columns.
class RawLyricsRecord {
  final int line;
  final int startOffset;
  final int contentEndOffset;
  final int endOffset;
  final String body;
  final String lineEnding;
  final Set<RawLyricsRecordKind> kinds;
  final List<LyricsEntry> entries;

  /// The associated cue, including a whole multiline cue for its constituent
  /// identifier, timing and payload records, if recognized by the parser.
  final LyricsLine? cue;

  /// Records containing recognized inline timing/styling/escape syntax are
  /// retained raw, not interpreted or rendered by this module.
  final bool hasInlineControls;

  final int? _plainOffset;

  RawLyricsRecord._(
      this.line,
      this.startOffset,
      this.contentEndOffset,
      this.endOffset,
      this.body,
      this.lineEnding,
      Iterable<RawLyricsRecordKind> kinds,
      Iterable<LyricsEntry> entries,
      this.cue,
      this.hasInlineControls,
      this._plainOffset)
      : kinds = Set.unmodifiable(kinds),
        entries = List.unmodifiable(entries);

  String get raw => body + lineEnding;

  /// Existing parser's model text, which may itself contain raw markup.
  /// This is not HTML/ASS rendering or entity decoding.
  String? get modelText => cue?.text;

  /// A safely mapped plain payload on this physical record, or null.
  /// Marked-up and otherwise ambiguous records deliberately return null.
  String? get plainText =>
      _plainOffset == null ? null : body.substring(_plainOffset!);

  bool get isPlainTextEditable => _plainOffset != null;
}

/// A lossless view of the supplied decoded Dart source string. Even unknown
/// or malformed physical records are retained. No encoding detection, HTML
/// decoding, style rendering or QRC/KRC binary decryption is attempted.
class RawLyricsDocument {
  final String source;
  final LyricsFormat format;
  final List<RawLyricsRecord> records;
  final List<LyricsEntry> entries;
  final List<Diagnostic> diagnostics;

  /// True when the ordinary parser returned a model (possibly diagnostics).
  /// If its projection fails, the raw records and original source remain.
  final bool normalizedAvailable;

  RawLyricsDocument._(
      this.source,
      this.format,
      Iterable<RawLyricsRecord> records,
      Iterable<LyricsEntry> entries,
      Iterable<Diagnostic> diagnostics,
      this.normalizedAvailable)
      : records = List.unmodifiable(records),
        entries = List.unmodifiable(entries),
        diagnostics = List.unmodifiable(diagnostics);

  bool get hasBom => source.startsWith('\uFEFF');
  String toSource() => source;

  RawLyricsRecord _record(int line) {
    if (line < 1 || line > records.length) {
      throw RawLyricsEditException(
          RawLyricsEditError.invalidLine, line, 'No such physical record');
    }
    return records[line - 1];
  }

  /// Explicit raw edit. The caller supplies the replacement body, without
  /// its line terminator; all other source code units remain unchanged.
  /// The returned document is reparsed and exposes any diagnostics.
  RawLyricsDocument replaceRecord(int line, String newBody) {
    final record = _record(line);
    if (newBody.contains('\r') || newBody.contains('\n')) {
      throw RawLyricsEditException(RawLyricsEditError.invalidReplacement, line,
          'Replace one physical record without a line terminator');
    }
    return readRawLyrics(
        source.substring(0, record.startOffset) +
            newBody +
            source.substring(record.contentEndOffset),
        format: format);
  }

  /// Strict plain-payload edit. Refuses raw markup, inline timing, empty or
  /// multiline replacement and ambiguous/recovered documents. Structural
  /// fields, timing and all other model entries must remain equivalent.
  RawLyricsDocument replacePlainText(int line, String text) {
    final record = _record(line);
    if (!_safeText(text)) {
      throw RawLyricsEditException(RawLyricsEditError.invalidReplacement, line,
          'Expected nonempty, single-line text without control syntax');
    }
    final offset = record._plainOffset;
    final cue = record.cue;
    if (offset == null ||
        cue == null ||
        !normalizedAvailable ||
        diagnostics.isNotEmpty) {
      throw RawLyricsEditException(RawLyricsEditError.unsafePlainText, line,
          'Cannot safely map this source record to plain text');
    }
    var expected = text;
    if (record.kinds.contains(RawLyricsRecordKind.cueText)) {
      final payload = records.where((r) =>
          identical(r.cue, cue) &&
          r.kinds.contains(RawLyricsRecordKind.cueText));
      final old = payload.map((r) => r.body).join('\n');
      if (old != cue.text) {
        throw RawLyricsEditException(RawLyricsEditError.unsafePlainText, line,
            'The original cue payload does not match its model');
      }
      expected = payload.map((r) => r.line == line ? text : r.body).join('\n');
    }
    final revised =
        replaceRecord(line, record.body.substring(0, offset) + text);
    if (!revised.normalizedAvailable ||
        revised.diagnostics.isNotEmpty ||
        _signature(entries, replace: cue, text: expected) !=
            _signature(revised.entries)) {
      throw RawLyricsEditException(RawLyricsEditError.unsafePlainText, line,
          'Replacement would change timing, structure or another cue');
    }
    return revised;
  }
}

final _lineEnd = RegExp(r'\r\n|\r|\n');
final _unsafe = RegExp(r'[<>{}\[\]&\\]|\r|\n|-->|\uFEFF');
final _wordMark = RegExp(r'<[0-9]+:[0-9]+\.[0-9]+>|<\d+,\d+,\d+>|\(\d+,\d+\)');
final _headerTag = RegExp(r'^\s*\[' + metadataKeyPattern + ':', unicode: true);
final _lineMark = RegExp(r'^\s*\[(?:\d+:\d+\.\d+|\d+,\d+)\]');
final _qrcEnvelope =
    RegExp(r'<\?xml|</?QrcInfos\b|</?LyricInfo\b|</?Lyric_[0-9]+\b');

bool _safeText(String text) =>
    text.trim().isNotEmpty && !_unsafe.hasMatch(text);

class _Physical {
  final int line;
  final int start;
  final int contentEnd;
  final int end;
  final String body;
  final String ending;
  final Set<RawLyricsRecordKind> kinds = {};
  final List<LyricsEntry> entries = [];
  LyricsLine? cue;
  _Physical(
      this.line, this.start, this.contentEnd, this.end, this.body, this.ending);
}

List<_Physical> _split(String source) {
  final output = <_Physical>[];
  var offset = 0;
  for (final end in _lineEnd.allMatches(source)) {
    output.add(_Physical(output.length + 1, offset, end.start, end.end,
        source.substring(offset, end.start), end[0]!));
    offset = end.end;
  }
  if (offset < source.length) {
    output.add(_Physical(output.length + 1, offset, source.length,
        source.length, source.substring(offset), ''));
  }
  return output;
}

_Physical? _at(List<_Physical> records, Token? token) {
  if (token == null || token.tokenIndex < 0) return null;
  final line = token.line;
  if (line == null || line < 1 || line > records.length) return null;
  return records[line - 1];
}

void _mark(List<_Physical> records, Token? token, RawLyricsRecordKind kind,
    [LyricsLine? cue]) {
  final record = _at(records, token);
  if (record == null) return;
  record.kinds.add(kind);
  if (cue != null) record.cue = cue;
}

LyricsLine? _cueAt(List<_Physical> records, Token? token) {
  final record = _at(records, token);
  if (record == null) return null;
  for (final entry in record.entries) {
    if (entry is LyricsLine) return entry;
  }
  return null;
}

// Use existing generated structural contexts for accepted subtitle records.
// Recovery/unknown rows remain in the physical list even if no context exists.
void _subtitleKinds(List<_Physical> rows, LyricsParseResult parsed) {
  final tree = parsed.tree;
  if (tree is srt.SrtFileContext) {
    for (final cue in tree.cues()) {
      final id = cue.INDEX_LINE()?.symbol;
      final line = _cueAt(rows, id);
      _mark(rows, id, RawLyricsRecordKind.cueIdentifier, line);
      _mark(
          rows, cue.TIMING_LINE()?.symbol, RawLyricsRecordKind.cueTiming, line);
      for (final text in cue.textLines()) {
        _mark(rows, text.start, RawLyricsRecordKind.cueText, line);
      }
    }
  } else if (tree is vtt.VttFileContext) {
    _mark(rows, tree.WEBVTT_LINE()?.symbol, RawLyricsRecordKind.header);
    for (final header in tree.headerLines()) {
      _mark(rows, header.start, RawLyricsRecordKind.header);
    }
    for (final block in tree.blocks()) {
      final cue = block.cue();
      if (cue != null) {
        final id = cue.identifierLine()?.TEXT_LINE()?.symbol;
        final clock = cue.TIMING_LINE()?.symbol;
        final line = _cueAt(rows, id ?? clock);
        _mark(rows, id, RawLyricsRecordKind.cueIdentifier, line);
        _mark(rows, clock, RawLyricsRecordKind.cueTiming, line);
        for (final text in cue.textLines()) {
          _mark(rows, text.start, RawLyricsRecordKind.cueText, line);
        }
        continue;
      }
      final other = block.otherBlock();
      if (other == null) continue;
      final kind = other.STYLE_LINE() != null
          ? RawLyricsRecordKind.style
          : other.REGION_LINE() != null
              ? RawLyricsRecordKind.region
              : RawLyricsRecordKind.comment;
      _mark(rows, other.start, kind);
      for (final text in other.textLines()) {
        _mark(rows, text.start, kind);
      }
    }
  } else if (tree is ass.AssFileContext) {
    var inStyle = false;
    for (final record in tree.records()) {
      final token = record.start;
      final raw = token?.text ?? '';
      RawLyricsRecordKind kind;
      if (record.SECTION_LINE() != null) {
        inStyle = raw.toLowerCase().contains('styles]');
        kind = RawLyricsRecordKind.section;
      } else if (record.FORMAT_LINE() != null) {
        kind = RawLyricsRecordKind.formatDeclaration;
      } else if (record.DIALOGUE_LINE() != null) {
        kind = RawLyricsRecordKind.dialogue;
      } else if (record.COMMENT_LINE() != null ||
          record.SEMICOLON_LINE() != null) {
        kind = RawLyricsRecordKind.comment;
      } else if (record.PROPERTY_LINE() != null) {
        kind = inStyle ? RawLyricsRecordKind.style : RawLyricsRecordKind.header;
      } else {
        kind = RawLyricsRecordKind.unknown;
      }
      _mark(rows, token, kind, _cueAt(rows, token));
    }
  }
}

bool _isSubtitle(LyricsFormat format) =>
    format == LyricsFormat.srt ||
    format == LyricsFormat.webvtt ||
    format == LyricsFormat.ass;

/// Keep all source strings independent of the parser's semantic projection.
/// Format detection defaults to enhanced LRC when ambiguous (as parseLyrics
/// does). Pass format explicitly for malformed or ambiguous decoded input.
RawLyricsDocument readRawLyrics(String source, {LyricsFormat? format}) {
  final rows = _split(source);
  var selected = format ?? LyricsFormat.enhanced;
  final diagnostics = <Diagnostic>[];
  final entries = <LyricsEntry>[];
  var available = false;
  if (format == null) {
    // Detection is best effort; an unknown document still has raw records.
    try {
      selected = detectLyricsFormat(source) ?? selected;
    } catch (_) {
      // The projection below provides diagnostics, or a failure marker.
    }
  }
  try {
    final parsed = parseLyrics(source,
        format: selected,
        strategy:
            selected == LyricsFormat.normal || selected == LyricsFormat.enhanced
                ? LyricsParseStrategy.recordLocal
                : LyricsParseStrategy.document);
    entries.addAll(parsed.entries);
    diagnostics.addAll(parsed.diagnostics);
    for (final entry in entries) {
      if (entry.line < 1 || entry.line > rows.length) continue;
      final r = rows[entry.line - 1];
      r.entries.add(entry);
      if (entry is LyricsLine) {
        // A merged physical record can contain multiple model lines; only
        // one cue is unambiguous for strict editing.
        if (r.cue == null) r.cue = entry;
      }
    }
    if (_isSubtitle(selected)) _subtitleKinds(rows, parsed);
    available = true;
  } catch (_) {
    diagnostics.add(const Diagnostic('rawProjectionFailed', 1, 0,
        'The semantic parser could not produce a complete model'));
    entries.clear();
    for (final row in rows) {
      row.entries.clear();
      row.cue = null;
    }
  }

  final result = <RawLyricsRecord>[];
  for (final row in rows) {
    final body = row.body;
    final clean =
        row.line == 1 && body.startsWith('\uFEFF') ? body.substring(1) : body;
    if (clean.trim().isEmpty) row.kinds.add(RawLyricsRecordKind.blank);
    if (!_isSubtitle(selected)) {
      if (row.entries.any((e) => e is LyricsMetadata) ||
          _headerTag.hasMatch(clean))
        row.kinds.add(RawLyricsRecordKind.metadata);
      if (row.entries.any((e) => e is LyricsLine) || _lineMark.hasMatch(clean))
        row.kinds.add(RawLyricsRecordKind.lyric);
      if (selected == LyricsFormat.qrc && _qrcEnvelope.hasMatch(clean)) {
        row.kinds.add(RawLyricsRecordKind.envelope);
      }
    }
    if (row.kinds.isEmpty) row.kinds.add(RawLyricsRecordKind.unknown);
    final cue = row.cue;
    final projected = cue?.text ?? '';
    final controls = _wordMark.hasMatch(body) ||
        (row.kinds.contains(RawLyricsRecordKind.cueText) ||
                row.kinds.contains(RawLyricsRecordKind.dialogue)) &&
            _unsafe.hasMatch(body) ||
        cue != null && (cue.subtimestamps.isNotEmpty || cue.singer != null);
    int? plainOffset;
    if (available &&
        diagnostics.isEmpty &&
        cue != null &&
        row.kinds.length == 1) {
      if (row.kinds.contains(RawLyricsRecordKind.cueText) && _safeText(body)) {
        plainOffset = 0;
      } else if ((row.kinds.contains(RawLyricsRecordKind.lyric) ||
              row.kinds.contains(RawLyricsRecordKind.dialogue)) &&
          row.entries.whereType<LyricsLine>().length == 1 &&
          cue.subtimestamps.isEmpty &&
          _safeText(projected) &&
          body.endsWith(projected) &&
          (selected == LyricsFormat.normal ||
              selected == LyricsFormat.enhanced ||
              selected == LyricsFormat.walaoke ||
              selected == LyricsFormat.ass)) {
        final offset = body.length - projected.length;
        if (selected != LyricsFormat.ass ||
            (offset > 0 && body[offset - 1] == ',')) plainOffset = offset;
      }
    }
    result.add(RawLyricsRecord._(row.line, row.start, row.contentEnd, row.end,
        body, row.ending, row.kinds, row.entries, cue, controls, plainOffset));
  }
  return RawLyricsDocument._(
      source, selected, result, entries, diagnostics, available);
}

List<Object?>? _clock(LyricsTimestamp? t) => t == null
    ? null
    : [
        t.line,
        t.column,
        t.raw,
        t.start?.inMicroseconds,
        t.duration?.inMicroseconds,
        t.offset?.inMicroseconds,
        t.flag,
      ];

// Compare structure and timing, not source offsets of the replacement text.
String _signature(List<LyricsEntry> entries,
        {LyricsLine? replace, String? text}) =>
    jsonEncode([
      for (final item in entries)
        if (item is LyricsMetadata)
          ['metadata', item.line, item.column, item.key, item.value]
        else if (item is LyricsLine)
          [
            'lyric',
            item.line,
            item.column,
            item.singer,
            item.attributes,
            item.timestamps.map(_clock).toList(),
            identical(item, replace) ? text : item.text,
            item.subtimestamps.map(_clock).toList()
          ]
    ]);
