part of 'lyrics.dart';

bool _subtitleFormat(LyricsFormat format) =>
    format == LyricsFormat.srt ||
    format == LyricsFormat.ass ||
    format == LyricsFormat.webvtt;

final _vttHeader = RegExp(r'^WEBVTT(?:[ \t]|\r|\n|$)');
final _assHeader = RegExp(
    r'^[ \t]*\[(?:Script Info|Events|V4\+? Styles)\][ \t]*$',
    multiLine: true,
    caseSensitive: false);
final _srtHeader = RegExp(
    r'^[ \t]*[0-9]+[ \t]*\n[ \t]*[0-9]{2,}:[0-9]{2}:[0-9]{2},[0-9]{3}[ \t]*-->',
    multiLine: true);
LyricsFormat? _detectSubtitle(String source) {
  final normalized = source
      .replaceFirst(RegExp(r'^\uFEFF'), '')
      .replaceAll(RegExp(r'\r\n?'), '\n')
      .trimLeft();
  if (_vttHeader.hasMatch(normalized)) return LyricsFormat.webvtt;
  if (_assHeader.hasMatch(normalized)) return LyricsFormat.ass;
  if (_srtHeader.hasMatch(normalized)) return LyricsFormat.srt;
  return null;
}

final _srtClockPair =
    RegExp(r'^[ \t]*([0-9]{2,}:[0-9]{2}:[0-9]{2},[0-9]{3})[ \t]*-->[ \t]*'
        r'([0-9]{2,}:[0-9]{2}:[0-9]{2},[0-9]{3})([ \t]+.*)?$');
final _vttClockPair =
    RegExp(r'^[ \t]*((?:[0-9]{2,}:)?[0-9]{2}:[0-9]{2}\.[0-9]{3})[ \t]+-->[ \t]+'
        r'((?:[0-9]{2,}:)?[0-9]{2}:[0-9]{2}\.[0-9]{3})([ \t]+.*)?$');
final _assClock = RegExp(r'^[0-9]+:[0-9]{2}:[0-9]{2}\.[0-9]{2}$');

Duration? _subtitleClock(String raw, LyricsFormat format) {
  if (format == LyricsFormat.ass && !_assClock.hasMatch(raw)) return null;
  final fields = raw.split(RegExp(r'[:.,]')).map(int.tryParse).toList();
  if (fields.any((n) => n == null)) return null;
  if (fields.length != 4 &&
      !(format == LyricsFormat.webvtt && fields.length == 3)) return null;
  final hours = fields.length == 4 ? fields.first! : 0;
  final minutes = fields[fields.length - 3]!;
  final seconds = fields[fields.length - 2]!;
  // The cap also avoids precision loss in Dart's JavaScript target.
  if (hours > 2500000 || minutes > 59 || seconds > 59) return null;
  final fraction = fields.last! * (format == LyricsFormat.ass ? 10 : 1);
  return Duration(
      hours: hours, minutes: minutes, seconds: seconds, milliseconds: fraction);
}

bool _realToken(Token? token) => token != null && token.tokenIndex >= 0;

class _SubtitleOutput {
  final LyricsFormat format;
  final LyricsParseScope scope;
  final LyricsMetadataStrategy metadataStrategy;
  final List<LyricsEntry> entries = [];
  final List<Diagnostic> diagnostics = [];
  bool seenCue = false;
  Duration? previousVttStart;
  _SubtitleOutput(this.format, this.scope, this.metadataStrategy);

  bool get includeLyrics => scope != LyricsParseScope.metadataOnly;

  void metadata(Token token, String key, String value) {
    if (scope == LyricsParseScope.lyricsOnly ||
        scope == LyricsParseScope.metadataOnly &&
            metadataStrategy == LyricsMetadataStrategy.headerOnly &&
            seenCue) {
      return;
    }
    entries.add(LyricsMetadata._(token, key, value));
  }

  void issue(String code, Token token, String message, [int offset = 0]) {
    final raw = token.text ?? '';
    diagnostics.add(Diagnostic(code, token.line ?? 1,
        token.charPositionInLine + _columnWidth(raw, 0, offset), message));
  }

  void cue(
      Token startRecord,
      Token timing,
      String rawStart,
      String rawEnd,
      int startOffset,
      int endOffset,
      String text,
      Map<String, String> attributes) {
    if (!includeLyrics) return;
    final start = _subtitleClock(rawStart, format);
    final end = _subtitleClock(rawEnd, format);
    Duration? duration;
    if (start == null) {
      issue(
          'invalidCueTimestamp', timing, 'Invalid cue start time', startOffset);
    }
    if (end == null) {
      issue('invalidCueTimestamp', timing, 'Invalid cue end time', endOffset);
    } else if (start != null) {
      if (end <= start) {
        issue('invalidCueInterval', timing, 'Cue end must be later than start',
            endOffset);
      } else {
        duration = end - start;
      }
    }
    if (format == LyricsFormat.webvtt && start != null) {
      final previous = previousVttStart;
      if (previous != null && start < previous) {
        issue('invalidCueOrder', timing,
            'WebVTT cues must be ordered by start time', startOffset);
      }
      previousVttStart = start;
    }
    final timestamp = LyricsTimestamp._subtitle(
        timing, startOffset, rawStart, start, duration);
    entries.add(LyricsLine._(startRecord, [timestamp],
        text.isEmpty ? [] : [LyricsSegment._(text)], null,
        attributes: attributes));
  }

  void pairedCue(Token startRecord, Token timing, String text,
      Map<String, String> attributes) {
    if (!includeLyrics) return;
    final raw = timing.text ?? '';
    final pattern = format == LyricsFormat.srt ? _srtClockPair : _vttClockPair;
    final match = pattern.firstMatch(raw);
    if (match == null) {
      issue('invalidCueTimestamp', timing, 'Expected start and end timestamps');
      return;
    }
    final start = match[1]!, end = match[2]!;
    final startOffset = raw.indexOf(start);
    final endOffset = raw.indexOf(end, startOffset + start.length);
    final settings = match[3]?.trim();
    if (settings != null && settings.isNotEmpty) {
      attributes['cue.settings'] = settings;
    }
    cue(startRecord, timing, start, end, startOffset, endOffset, text,
        attributes);
  }
}

String _subtitleText(Iterable<ParserRuleContext> lines) => lines
    .where((line) => _realToken(line.start))
    .map((line) => line.start!.text ?? '')
    .join('\n');

void _readSrt(srt_parser.SrtFileContext tree, _SubtitleOutput out) {
  for (final cue in tree.cues()) {
    out.seenCue = true;
    if (!out.includeLyrics) continue;
    final index = cue.INDEX_LINE()?.symbol;
    final clock = cue.TIMING_LINE()?.symbol;
    if (!_realToken(index) || !_realToken(clock)) continue;
    final id = index!.text!.trim();
    final number = int.tryParse(id);
    if (number == null || number <= 0) {
      out.issue('invalidCueIndex', index, 'Expected a positive SRT cue index');
    }
    out.pairedCue(
        index, clock!, _subtitleText(cue.textLines()), {'cue.identifier': id});
  }
}

void _readVtt(vtt_parser.VttFileContext tree, _SubtitleOutput out) {
  final header = tree.WEBVTT_LINE()?.symbol;
  if (_realToken(header)) {
    final suffix = header!.text!.substring('WEBVTT'.length).trim();
    if (suffix.isNotEmpty) out.metadata(header, 'webvtt.header', suffix);
  }
  for (final line in tree.headerLines()) {
    final token = line.start;
    if (_realToken(token)) {
      out.metadata(token!, 'webvtt.header', token.text ?? '');
    }
  }
  for (final block in tree.blocks()) {
    final cue = block.cue();
    if (cue != null) {
      out.seenCue = true;
      if (!out.includeLyrics) continue;
      final clock = cue.TIMING_LINE()?.symbol;
      if (!_realToken(clock)) continue;
      final id = cue.identifierLine()?.TEXT_LINE()?.symbol;
      final attributes = <String, String>{};
      if (_realToken(id)) attributes['cue.identifier'] = id!.text!;
      out.pairedCue(_realToken(id) ? id! : clock!, clock!,
          _subtitleText(cue.textLines()), attributes);
      continue;
    }
    final other = block.otherBlock();
    final token = other?.start;
    if (other != null && _realToken(token)) {
      final start = token!.text ?? '';
      if (out.seenCue &&
          (other.STYLE_LINE() != null || other.REGION_LINE() != null)) {
        out.issue('invalidVttBlockOrder', token,
            'STYLE and REGION blocks precede timed cues');
      }
      final lines = _subtitleText(other.textLines());
      out.metadata(
          token, 'webvtt.block', lines.isEmpty ? start : '$start\n$lines');
    }
  }
}

class _AssField {
  final String raw;
  final int offset;
  _AssField(this.raw, this.offset);
  String get trimmed => raw.trim();
  int get valueOffset => offset + raw.length - raw.trimLeft().length;
}

// Text is last by specification and may contain arbitrary commas. Split only
// the declared non-text fields instead of losing text after the first comma.
List<_AssField>? _assFields(String raw, int start, int count) {
  final values = <_AssField>[];
  var pos = start;
  for (var i = 0; i < count - 1; i++) {
    final comma = raw.indexOf(',', pos);
    if (comma < 0) return null;
    values.add(_AssField(raw.substring(pos, comma), pos));
    pos = comma + 1;
  }
  values.add(_AssField(raw.substring(pos), pos));
  return values;
}

void _readAss(ass_parser.AssFileContext tree, _SubtitleOutput out) {
  String section = '';
  List<String>? fields;
  var recognizedSection = false;
  for (final record in tree.records()) {
    final token = record.start;
    if (!_realToken(token)) continue;
    final raw = token!.text ?? '';
    if (record.SECTION_LINE() != null) {
      section = raw
          .trim()
          .replaceFirst('[', '')
          .replaceFirst(']', '')
          .trim()
          .toLowerCase();
      if (section == 'events' ||
          section == 'script info' ||
          section == 'v4 styles' ||
          section == 'v4+ styles') {
        recognizedSection = true;
      }
      fields = null;
      out.metadata(token, 'ass.section', raw);
      continue;
    }
    final colon = raw.indexOf(':');
    if (record.FORMAT_LINE() != null) {
      out.metadata(token, 'ass.format', raw);
      if (section == 'events') {
        final names = raw
            .substring(colon + 1)
            .split(',')
            .map((x) => x.trim().toLowerCase())
            .toList();
        if (names.isEmpty ||
            names.last != 'text' ||
            !names.contains('start') ||
            !names.contains('end') ||
            names.any((n) => n.isEmpty) ||
            names.toSet().length != names.length) {
          out.issue('invalidAssFormat', token,
              'Events Format requires unique Start, End and final Text fields');
          fields = null;
        } else {
          fields = names;
        }
      }
      continue;
    }
    if (record.DIALOGUE_LINE() != null) {
      out.seenCue = true;
      if (!out.includeLyrics) continue;
      if (section != 'events' || fields == null) {
        out.issue('missingAssFormat', token,
            'Dialogue requires an [Events] section with a valid Format');
        continue;
      }
      final values = _assFields(raw, colon + 1, fields.length);
      if (values == null) {
        out.issue('invalidAssDialogue', token,
            'Dialogue does not contain all declared Format fields');
        continue;
      }
      final named = <String, _AssField>{
        for (var i = 0; i < fields.length; i++) fields[i]: values[i]
      };
      final start = named['start']!, end = named['end']!;
      final attributes = <String, String>{};
      for (final name in fields) {
        if (name != 'start' && name != 'end' && name != 'text') {
          attributes['ass.$name'] = named[name]!.trimmed;
        }
      }
      out.cue(token, token, start.trimmed, end.trimmed, start.valueOffset,
          end.valueOffset, named['text']!.raw, attributes);
      continue;
    }
    if (record.COMMENT_LINE() != null || record.SEMICOLON_LINE() != null) {
      out.metadata(token, 'ass.comment', raw);
    } else if (record.PROPERTY_LINE() != null) {
      out.metadata(token, 'ass.property', raw);
    } else {
      out.metadata(token, 'ass.raw', raw);
    }
  }
  if (!recognizedSection && tree.records().isNotEmpty) {
    out.issue('invalidAssDocument', tree.start!,
        'Expected an ASS/SSA section header');
  }
}

LyricsParseResult _parseSubtitle(String source, LyricsFormat format,
    LyricsParseScope scope, LyricsMetadataStrategy metadataStrategy) {
  // SRT has no metadata records. Avoid parsing its body in metadata-only mode.
  final selected =
      format == LyricsFormat.srt && scope == LyricsParseScope.metadataOnly
          ? ''
          : source;
  final input =
      InputStream.fromString(selected.replaceAll(RegExp(r'\r(?!\n)'), '\n'));
  final lexerErrors = _Errors();
  final errors = _Errors();
  final out = _SubtitleOutput(format, scope, metadataStrategy);
  CommonTokenStream tokens(Lexer lexer) {
    lexer.removeErrorListeners();
    lexer.addErrorListener(lexerErrors);
    return CommonTokenStream(lexer);
  }

  ParserRuleContext parse(Parser parser, ParserRuleContext Function() entry) {
    parser.removeErrorListeners();
    parser.addErrorListener(errors);
    parser.interpreter!.predictionMode = PredictionMode.SLL;
    var tree = entry();
    if (parser.numberOfSyntaxErrors != 0) {
      parser.reset();
      errors.diagnostics.clear();
      parser.interpreter!.predictionMode = PredictionMode.LL;
      tree = entry();
    }
    return tree;
  }

  final Parser parser;
  final ParserRuleContext tree;
  switch (format) {
    case LyricsFormat.srt:
      final p = srt_parser.SrtParser(tokens(srt_lexer.SrtLexer(input)));
      parser = p;
      final t = parse(p, p.srtFile) as srt_parser.SrtFileContext;
      tree = t;
      _readSrt(t, out);
      break;
    case LyricsFormat.webvtt:
      final p = vtt_parser.VttParser(tokens(vtt_lexer.VttLexer(input)));
      parser = p;
      final t = parse(p, p.vttFile) as vtt_parser.VttFileContext;
      tree = t;
      _readVtt(t, out);
      break;
    case LyricsFormat.ass:
      final p = ass_parser.AssParser(tokens(ass_lexer.AssLexer(input)));
      parser = p;
      final t = parse(p, p.assFile) as ass_parser.AssFileContext;
      tree = t;
      _readAss(t, out);
      break;
    default:
      throw ArgumentError.value(format, 'format', 'Expected a subtitle format');
  }
  return LyricsParseResult._withEntries(
      format,
      parser,
      tree,
      List.unmodifiable([
        ...lexerErrors.diagnostics,
        ...errors.diagnostics,
        ...out.diagnostics
      ]),
      List.unmodifiable(out.entries));
}
