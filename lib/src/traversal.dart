part of 'lyrics.dart';

/// A logical entry. Merged entries share a line number but have distinct columns.
abstract class LyricsEntry {
  final int line;
  final int column;

  LyricsEntry._position(this.line, this.column);

  LyricsEntry._(Token start)
      : line = start.line ?? 1,
        column = start.charPositionInLine;
}

class LyricsMetadata extends LyricsEntry {
  final String key;
  final String value;

  LyricsMetadata._(Token start, this.key, this.value) : super._(start);

  /// Creates a metadata record for a model-based editor.
  LyricsMetadata.create(this.key, this.value, {int line = 1, int column = 0})
      : super._position(line, column);
}

class LyricsLine extends LyricsEntry {
  /// All leading timestamps, including repeated LRC timestamps.
  final List<LyricsTimestamp> timestamps;
  final List<LyricsSegment> segments;

  /// Explicit Walaoke prefix (M:, F: or D:), null on unmarked lines.
  final String? singer;

  /// Subtitle-specific raw fields such as cue identifiers/settings and ASS
  /// Dialogue attributes. Empty for LRC, Walaoke, QRC and KRC.
  final Map<String, String> attributes;

  LyricsLine._(Token start, List<LyricsTimestamp> timestamps,
      List<LyricsSegment> segments, this.singer,
      {Map<String, String> attributes = const {}})
      : timestamps = List.unmodifiable(timestamps),
        segments = List.unmodifiable(segments),
        attributes = Map.unmodifiable(attributes),
        super._(start);

  /// Creates an immutable cue without requiring a parser context.
  LyricsLine.create(
      {required Iterable<LyricsTimestamp> timestamps,
      Iterable<LyricsSegment> segments = const [],
      this.singer,
      Map<String, String> attributes = const {},
      int line = 1,
      int column = 0})
      : timestamps = List.unmodifiable(timestamps),
        segments = List.unmodifiable(segments),
        attributes = Map.unmodifiable(attributes),
        super._position(line, column);

  /// Convenience constructor for one occurrence and either plain or timed text.
  factory LyricsLine.cue(
      {required Duration start,
      Duration? duration,
      String? text,
      Iterable<LyricsSegment>? segments,
      String? singer,
      Map<String, String> attributes = const {},
      int line = 1,
      int column = 0}) {
    if (text != null && segments != null) {
      throw ArgumentError('Supply either text or segments, not both.');
    }
    return LyricsLine.create(
        timestamps: [
          LyricsTimestamp.create(
              start: start, duration: duration, line: line, column: column)
        ],
        segments: segments ??
            (text == null || text.isEmpty
                ? const []
                : [LyricsSegment.create(text)]),
        singer: singer,
        attributes: attributes,
        line: line,
        column: column);
  }

  LyricsLine._scanned(
      int row, int col, List<LyricsTimestamp> times, List<LyricsSegment> parts)
      : timestamps = List.unmodifiable(times),
        segments = List.unmodifiable(parts),
        singer = null,
        attributes = const {},
        super._position(row, col);

  LyricsLine._occurrence(LyricsLine source, LyricsTimestamp timestamp,
      Iterable<LyricsSegment> parts)
      : timestamps = List.unmodifiable([timestamp]),
        segments = List.unmodifiable(parts),
        singer = source.singer,
        attributes = source.attributes,
        super._position(source.line, source.column);

  String get text => segments.map((segment) => segment.text).join();

  Iterable<LyricsTimestamp> get subtimestamps =>
      segments.map((segment) => segment.timestamp).whereType<LyricsTimestamp>();
}

class LyricsSegment {
  /// Can be empty for consecutive or terminal enhanced LRC timestamps.
  final String text;

  /// Null for text without its own word timing.
  final LyricsTimestamp? timestamp;

  LyricsSegment._(this.text, [this.timestamp]);

  /// Constructs literal or explicitly timed text, including empty clock markers.
  LyricsSegment.create(this.text, {this.timestamp});
}

class LyricsTimestamp {
  final int line;
  final int column;
  final String raw;

  /// Absolute time before applying any global offset. Null for invalid values.
  final Duration? start;

  /// Explicit duration in QRC, KRC and subtitle cue intervals, otherwise null.
  final Duration? duration;

  /// Explicit end, when both start and duration are available.
  Duration? get end =>
      start == null || duration == null ? null : start! + duration!;

  /// Original KRC word offset from the line start.
  final Duration? offset;

  /// Third numeric field of a KRC word timestamp.
  final int? flag;

  /// Constructs a typed clock. No duration, flag or offset is inferred.
  /// Source [raw] is empty because no original token exists.
  LyricsTimestamp.create(
      {required this.start,
      this.duration,
      this.offset,
      this.flag,
      this.line = 1,
      this.column = 0})
      : raw = '';

  LyricsTimestamp._scanned(this.line, this.column, this.raw, this.start)
      : duration = null,
        offset = null,
        flag = null;

  // Preserve the original token and source coordinates for diagnostics while
  // shifting the typed playback clock of an expanded repeated occurrence.
  LyricsTimestamp._shifted(LyricsTimestamp source, Duration shift)
      : line = source.line,
        column = source.column,
        raw = source.raw,
        start = source.start == null ? null : source.start! + shift,
        duration = source.duration,
        offset = source.offset,
        flag = source.flag;

  LyricsTimestamp._subtitle(
      Token token, int startOffset, this.raw, this.start, this.duration)
      : line = token.line ?? 1,
        column = token.charPositionInLine +
            _columnWidth(token.text ?? '', 0, startOffset),
        offset = null,
        flag = null;

  LyricsTimestamp._(ParserRuleContext tag, this.start,
      {this.duration, this.offset, this.flag})
      : line = tag.start!.line ?? 1,
        column = tag.start!.charPositionInLine,
        raw = tag.text;
}

// Walaoke retains its combined VOICE token; custom [M:...] metadata has
// the colon inside voiceMetadataKey rather than a separate token.
MapEntry<String, ParserRuleContext>? _metadataParts(ParserRuleContext node) {
  final raw = node.getChild(1)?.text;
  if (raw == null) return null;
  final combined = raw.endsWith(':');
  final key = combined ? raw.substring(0, raw.length - 1) : raw;
  final value = node.getChild(combined ? 2 : 3);
  return value is ParserRuleContext ? MapEntry(key, value) : null;
}

Iterable<LyricsEntry> _readEntries(LyricsParseResult result) sync* {
  final names = result.parser.ruleNames;
  for (final node in _walk(result.tree)) {
    switch (names[node.ruleIndex]) {
      case 'idLine':
        final parts = _metadataParts(node);
        if (parts != null) {
          yield LyricsMetadata._(node.start!, parts.key, parts.value.text);
        }
        break;
      case 'timedLine':
        yield _readLine(result, node);
        break;
    }
  }
}

LyricsLine _readLine(LyricsParseResult result, ParserRuleContext line) {
  final names = result.parser.ruleNames;
  final timestamps = <LyricsTimestamp>[];
  final segments = <LyricsSegment>[];
  String? singer;

  // LRC splits text into tokens. Group them up to the next word timestamp.
  final text = StringBuffer();
  LyricsTimestamp? pending;
  void flush() {
    if (text.isNotEmpty || pending != null) {
      segments.add(LyricsSegment._(text.toString(), pending));
      text.clear();
      pending = null;
    }
  }

  for (final node in _walk(line)) {
    switch (names[node.ruleIndex]) {
      case 'timeTag':
        final milliseconds = result.format == LyricsFormat.qrc ||
            result.format == LyricsFormat.krc;
        timestamps.add(milliseconds ? _millisecondTime(node) : _lrcTime(node));
        break;
      case 'singer':
        singer = node.text;
        break;
      case 'lyrics':
        text.write(node.text);
        break;
      case 'subtimeTag':
        flush();
        pending = _lrcTime(node);
        break;
      case 'untimedText':
        segments.add(LyricsSegment._(node.text));
        break;
      case 'word':
        // QRC and KRC put wordTime on opposite sides of wordText.
        String word = '';
        LyricsTimestamp? timing;
        for (final part in node.children ?? const <ParseTree>[]) {
          if (part is! ParserRuleContext) continue;
          if (names[part.ruleIndex] == 'wordText') word = part.text;
          if (names[part.ruleIndex] == 'wordTime' &&
              part.getChild(0) is TerminalNode) {
            timing = _millisecondTime(part,
                relativeTo: result.format == LyricsFormat.krc
                    ? timestamps.first
                    : null);
          }
        }
        // Preserve malformed word markers as literal text for recovery.
        segments
            .add(LyricsSegment._(timing == null ? node.text : word, timing));
        break;
    }
  }
  flush();
  return LyricsLine._(line.start!, timestamps, segments, singer);
}

LyricsTimestamp _lrcTime(ParserRuleContext tag) {
  final minutes = int.tryParse(tag.getChild(1)?.text ?? '');
  final seconds = int.tryParse(tag.getChild(3)?.text ?? '');
  final fraction = tag.getChild(5)?.text ?? '';
  final micros = int.tryParse(fraction.padRight(6, '0').substring(0, 6));
  if (minutes == null || seconds == null || seconds >= 60 || micros == null) {
    return LyricsTimestamp._(tag, null);
  }
  return LyricsTimestamp._(
      tag, Duration(minutes: minutes, seconds: seconds, microseconds: micros));
}

LyricsTimestamp _millisecondTime(ParserRuleContext tag,
    {LyricsTimestamp? relativeTo}) {
  // Each word marker is a single lexer token. Use the same field order
  // for [line start,duration], (word start,duration) and <offset,duration,flag>.
  final raw = tag.text;
  final fields = raw.substring(1, raw.length - 1).split(',');
  Duration? field(int i) {
    final ms = int.tryParse(fields[i]);
    return ms == null ? null : Duration(milliseconds: ms);
  }

  final first = field(0);
  final duration = field(1);
  if (relativeTo == null) {
    return LyricsTimestamp._(tag, first, duration: duration);
  }
  final base = relativeTo.start;
  final start = first == null || base == null ? null : base + first;
  return LyricsTimestamp._(tag, start,
      duration: duration, offset: first, flag: int.tryParse(fields[2]));
}
