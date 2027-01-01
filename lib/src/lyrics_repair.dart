import 'package:antlr4/antlr4.dart';

import 'lyrics.dart';
import 'metadata_key.dart';

/// Safe structural fixes by default; best effort also permits clock rollover.
enum LyricsRepairMode { safe, bestEffort }

/// An applied source edit. Coordinates refer to the source immediately before
/// this edit (edits are listed in application order).
class LyricsRepairChange {
  final String code;
  final int line;
  final int column;
  final int offset;
  final String before;
  final String after;

  const LyricsRepairChange(
      this.code, this.line, this.column, this.offset, this.before, this.after);
}

/// Repaired decoded source, with original and remaining ANTLR diagnostics.
class LyricsRepairResult {
  final String source;
  final LyricsFormat format;
  final List<LyricsRepairChange> changes;
  final List<Diagnostic> originalDiagnostics;
  final List<Diagnostic> diagnostics;

  LyricsRepairResult._(
      this.source,
      this.format,
      List<LyricsRepairChange> changes,
      List<Diagnostic> originalDiagnostics,
      List<Diagnostic> diagnostics)
      : changes = List.unmodifiable(changes),
        originalDiagnostics = List.unmodifiable(originalDiagnostics),
        diagnostics = List.unmodifiable(diagnostics);

  bool get changed => changes.isNotEmpty;
  bool get isValid => diagnostics.isEmpty;
}

final _clock = RegExp(r'^[\[<](\d+):(\d+)\.(\d+)');
final _milliseconds = RegExp(r'^\[\d+,\d+');
final _metadata =
    RegExp(r'^\[' + metadataKeyPattern + r':[^\[\]\r\n]*$', unicode: true);
final _qrcWord = RegExp(r'^\(\d+,\d+$');
final _krcWord = RegExp(r'^<\d+,\d+,\d+$');
final _lineBreak = RegExp(r'\r\n|\r|\n');

class _SourcePositions {
  final String source;
  final List<int> starts = [0];
  final List<int> ends = [];
  final List<String> endings = [];

  _SourcePositions(this.source) {
    for (final m in _lineBreak.allMatches(source)) {
      ends.add(m.start);
      endings.add(m.group(0)!);
      starts.add(m.end);
    }
    ends.add(source.length);
    endings.add('');
  }

  // Check the actual source, because a parser using normalized line endings
  // or different character-position units must not edit the wrong substring.
  int? at(int line, int column, String expected) {
    if (line < 1 || line > starts.length || column < 0) return null;
    // ANTLR InputStream.fromString counts Unicode code points, while
    // Dart String offsets count UTF-16 code units.
    var offset = starts[line - 1];
    final end = ends[line - 1];
    for (var i = 0; i < column; i++) {
      if (offset >= end) return null;
      final first = source.codeUnitAt(offset++);
      if (first >= 0xd800 && first <= 0xdbff && offset < end) {
        final second = source.codeUnitAt(offset);
        if (second >= 0xdc00 && second <= 0xdfff) offset++;
      }
    }
    if (offset + expected.length <= end &&
        source.startsWith(expected, offset)) {
      return offset;
    }
    return null;
  }

  String newlineAt(int line) {
    final own = endings[line - 1];
    if (own.isNotEmpty) return own;
    if (line > 1) return endings[line - 2];
    return '\n';
  }
}

bool _isLrc(LyricsFormat format) =>
    format == LyricsFormat.normal ||
    format == LyricsFormat.enhanced ||
    format == LyricsFormat.walaoke;

String? _rollClock(String raw) {
  final match = _clock.firstMatch(raw);
  if (match == null) return null;
  final minutes = int.tryParse(match.group(1)!);
  final seconds = int.tryParse(match.group(2)!);
  // Bound the arithmetic to an exact portable integer range. Unreasonable
  // values remain diagnostics rather than risking overflow/wrapped clocks.
  if (minutes == null ||
      seconds == null ||
      seconds < 60 ||
      minutes > 100000000 ||
      seconds > 100000000) {
    return null;
  }
  final m = (minutes + seconds ~/ 60).toString().padLeft(2, '0');
  final s = (seconds % 60).toString().padLeft(2, '0');
  return raw[0] +
      m +
      ':' +
      s +
      '.' +
      match.group(3)! +
      raw.substring(match.end);
}

List<LyricsRepairChange> _suggest(
    String source, LyricsParseResult parsed, LyricsRepairMode mode) {
  final format = parsed.format;
  // The subtitle parsers report native structure/timing errors but we do
  // not infer missing intervals, event fields or style markup. Wrapped QRC
  // may contain XML attributes; only decoded unwrapped text is editable.
  if (format == LyricsFormat.srt ||
      format == LyricsFormat.ass ||
      format == LyricsFormat.webvtt ||
      (format == LyricsFormat.qrc && source.contains('<QrcInfos'))) {
    return [];
  }

  final positions = _SourcePositions(source);
  final changes = <LyricsRepairChange>[];
  void suggest(ParserRuleContext node, String code, int relative, String before,
      String after) {
    final token = node.start;
    final raw = node.text;
    if (token == null || token.line == null) return;
    final line = token.line!;
    final column = token.charPositionInLine;
    final start = positions.at(line, column, raw);
    if (start == null ||
        relative < 0 ||
        relative + before.length > raw.length ||
        !source.startsWith(before, start + relative)) return;
    changes.add(LyricsRepairChange(
        code,
        line,
        start - positions.starts[line - 1] + relative,
        start + relative,
        before,
        after));
  }

  for (final node in parsed.contexts('missingClosingBracket')) {
    final raw = node.text;
    final match = (_isLrc(format) ? _clock : _milliseconds).firstMatch(raw);
    if (match != null) {
      if (_isLrc(format)) {
        final sec = int.tryParse(match.group(2)!);
        if (sec == null || sec >= 60) {
          if (mode != LyricsRepairMode.bestEffort) continue;
          final prefix = match.group(0)!;
          final fixed = _rollClock(prefix);
          if (fixed == null) continue;
          suggest(node, 'missingClosingBracket', 0, prefix, fixed + ']');
          continue;
        }
      }
      suggest(node, 'missingClosingBracket', match.end, '', ']');
    } else if (_metadata.hasMatch(raw)) {
      // Metadata has no clock; an unclosed, simple tag at physical EOL is
      // safe to close. Do not guess bracket placement in nested content.
      final token = node.start;
      if (token?.line != null) {
        final offset =
            positions.at(token!.line!, token.charPositionInLine, raw);
        if (offset != null &&
            offset + raw.length == positions.ends[token.line! - 1]) {
          suggest(node, 'missingClosingBracket', raw.length, '', ']');
        }
      }
    }
  }
  for (final node in parsed.contexts('missingWordClose')) {
    final raw = node.text;
    if (format == LyricsFormat.enhanced) {
      final match = _clock.firstMatch(raw);
      if (match == null || match.end != raw.length) continue;
      final seconds = int.tryParse(match.group(2)!);
      if (seconds == null || seconds >= 60) {
        if (mode != LyricsRepairMode.bestEffort) continue;
        final fixed = _rollClock(raw);
        if (fixed != null)
          suggest(node, 'missingWordClose', 0, raw, fixed + '>');
      } else {
        suggest(node, 'missingWordClose', raw.length, '', '>');
      }
    } else if (format == LyricsFormat.qrc && _qrcWord.hasMatch(raw)) {
      suggest(node, 'missingWordClose', raw.length, '', ')');
    } else if (format == LyricsFormat.krc && _krcWord.hasMatch(raw)) {
      suggest(node, 'missingWordClose', raw.length, '', '>');
    }
  }
  for (final node in parsed.contexts('mergedLine')) {
    final token = node.start;
    if (token?.line != null) {
      suggest(node, 'mergedLine', 0, '', positions.newlineAt(token!.line!));
    }
  }
  if (mode == LyricsRepairMode.bestEffort && _isLrc(format)) {
    for (final rule in ['timeTag', 'subtimeTag']) {
      for (final node in parsed.contexts(rule)) {
        final raw = node.text;
        final fixed = _rollClock(raw);
        if (fixed != null) suggest(node, 'invalidSeconds', 0, raw, fixed);
      }
    }
  }
  // Applying from the end keeps all earlier source positions stable. Never
  // apply overlapping edits; a later pass will reconsider any deferred ones.
  changes.sort((a, b) {
    final order = b.offset.compareTo(a.offset);
    return order != 0 ? order : b.before.length.compareTo(a.before.length);
  });
  final selected = <LyricsRepairChange>[];
  var right = source.length + 1;
  for (final change in changes) {
    if (change.offset >= right || change.offset + change.before.length > right)
      continue;
    selected.add(change);
    right = change.offset;
  }
  return selected;
}

bool _improves(List<Diagnostic> previous, List<Diagnostic> next) {
  if (next.length >= previous.length) return false;
  final available = <String, int>{};
  for (final issue in previous) {
    available[issue.code] = (available[issue.code] ?? 0) + 1;
  }
  for (final issue in next) {
    final count = available[issue.code] ?? 0;
    if (count == 0) return false;
    available[issue.code] = count - 1;
  }
  return true;
}

/// Correct recognized recovery rules without inventing text or timing.
///
/// The default format is enhanced LRC, just like [parseLyrics]. Pass another
/// format explicitly. Valid input is returned byte-for-byte at the Dart
/// string level. Changes are accepted only when ANTLR diagnostics decrease
/// without adding new diagnostic codes/counts. Ambiguous incomplete clocks,
/// surplus brackets, subtitle errors and wrapped QRC are left for review.
/// Best effort optionally normalizes seconds >= 60; neither mode guesses
/// missing timestamps or sorts cues. No file is written by this function.
LyricsRepairResult repairLyrics(String source,
    {LyricsFormat? format, LyricsRepairMode mode = LyricsRepairMode.safe}) {
  final selected = format ?? LyricsFormat.enhanced;
  LyricsParseResult validate(String value) => parseLyrics(value,
      format: selected, strategy: LyricsParseStrategy.recordLocal);

  var current = source;
  var parsed = validate(current);
  final original = parsed.diagnostics;
  final applied = <LyricsRepairChange>[];
  // Every accepted pass strictly reduces the finite number of diagnostics.
  while (parsed.diagnostics.isNotEmpty) {
    final suggestions = _suggest(current, parsed, mode);
    if (suggestions.isEmpty) break;
    String apply(List<LyricsRepairChange> edits) {
      var candidate = current;
      for (final change in edits) {
        candidate = candidate.replaceRange(
            change.offset, change.offset + change.before.length, change.after);
      }
      return candidate;
    }

    var accepted = suggestions;
    var candidate = apply(accepted);
    var checked = validate(candidate);
    if (!_improves(parsed.diagnostics, checked.diagnostics)) {
      // A batch can expose an unrelated malformed record. Try conservative
      // individual repairs rather than discarding every otherwise safe edit.
      var found = false;
      for (final suggestion in suggestions) {
        final single = [suggestion];
        candidate = apply(single);
        checked = validate(candidate);
        if (_improves(parsed.diagnostics, checked.diagnostics)) {
          accepted = single;
          found = true;
          break;
        }
      }
      if (!found) break;
    }
    current = candidate;
    parsed = checked;
    applied.addAll(accepted);
  }
  return LyricsRepairResult._(
      current, selected, applied, original, parsed.diagnostics);
}
