import 'lyrics.dart';

/// A native subtitle payload span. Offsets are UTF-16 code-unit offsets into
/// [SubtitleTimingResult.source], not physical file coordinates. [raw] keeps
/// every control character; [payload] excludes its opening timing marker
/// (or ASS override block), but may still contain native style markup.
class SubtitleTimingSpan {
  final int startOffset;
  final int endOffset;
  final String raw;
  final String payload;
  final String? marker;
  final Duration? start;
  final Duration? duration;

  const SubtitleTimingSpan._(
    this.startOffset,
    this.endOffset,
    this.raw,
    this.payload,
    this.marker,
    this.start,
    this.duration,
  );

  Duration? get end =>
      start == null || duration == null ? null : start! + duration!;

  /// Word/phrase model for consumers that need typed absolute timing.
  /// Styling is not interpreted; use [raw] to reproduce the original.
  LyricsSegment get segment => LyricsSegment.create(
    payload,
    timestamp: start == null
        ? null
        : LyricsTimestamp.create(start: start, duration: duration),
  );
}

class SubtitleTimingIssue {
  final String code;
  final int offset;
  final String message;

  const SubtitleTimingIssue(this.code, this.offset, this.message);
}

class SubtitleTimingResult {
  final String source;
  final List<SubtitleTimingSpan> spans;
  final List<SubtitleTimingIssue> issues;

  SubtitleTimingResult._(
    this.source,
    Iterable<SubtitleTimingSpan> spans,
    Iterable<SubtitleTimingIssue> issues,
  ) : spans = List.unmodifiable(spans),
      issues = List.unmodifiable(issues);

  bool get isValid => issues.isEmpty;
  bool get hasTiming => spans.any((span) => span.start != null);
}

class _Marker {
  final int begin;
  final int end;
  final String raw;
  final Duration value;

  _Marker(this.begin, this.end, this.raw, this.value);
}

final _vttClock = RegExp(
  r'^(?:([0-9]{2,}):)?([0-9]{2}):([0-9]{2})\.([0-9]{3})$',
);
final _assTag = RegExp(r'^\\(kf|ko|kt|k|K)(?![A-Za-z])');
final _digits = RegExp(r'^[0-9]+$');

Duration? _parseVttClock(String value) {
  final m = _vttClock.firstMatch(value);
  if (m == null) return null;
  final h = int.tryParse(m[1] ?? '0');
  final min = int.parse(m[2]!);
  final sec = int.parse(m[3]!);
  if (h == null || h > 2500000 || min > 59 || sec > 59) return null;
  return Duration(
    hours: h,
    minutes: min,
    seconds: sec,
    milliseconds: int.parse(m[4]!),
  );
}

SubtitleTimingSpan _span(
  String text,
  int begin,
  int end, {
  int? payloadStart,
  String? marker,
  Duration? start,
  Duration? duration,
}) => SubtitleTimingSpan._(
  begin,
  end,
  text.substring(begin, end),
  text.substring(payloadStart ?? begin, end),
  marker,
  start,
  duration,
);

SubtitleTimingResult _unchanged(
  String text, [
  Iterable<SubtitleTimingIssue> issues = const [],
]) => SubtitleTimingResult._(
  text,
  text.isEmpty ? [] : [_span(text, 0, text.length)],
  issues,
);

/// Opt-in analysis of native subtitle markup. The original [LyricsLine.text],
/// [LyricsLine.segments] and native conversion behavior are never changed.
/// WebVTT timestamps are absolute, strictly increasing inside the cue.
/// ASS \k, \K, \kf, \ko supply relative centisecond lengths, not word
/// boundaries inferred from text. ASS \kt, ambiguous or malformed markers
/// are reported without guessed timing. A result with issues retains all
/// raw source in a single untimed span.
extension SubtitleTimingReader on LyricsLine {
  SubtitleTimingResult readSubtitleTiming(LyricsFormat format) {
    final source = text;
    if (format != LyricsFormat.webvtt && format != LyricsFormat.ass) {
      throw ArgumentError.value(format, 'format', 'Expected WebVTT or ASS/SSA');
    }
    if (timestamps.length != 1 ||
        timestamps.single.start == null ||
        timestamps.single.end == null ||
        timestamps.single.end! <= timestamps.single.start!) {
      return _unchanged(source, const [
        SubtitleTimingIssue(
          'invalidCueInterval',
          0,
          'Valid cue interval required',
        ),
      ]);
    }
    final start = timestamps.single.start!;
    final end = timestamps.single.end!;
    return format == LyricsFormat.webvtt
        ? _readVttTiming(source, start, end)
        : _readAssTiming(source, start, end);
  }
}

SubtitleTimingResult _readVttTiming(String text, Duration start, Duration end) {
  final markers = <_Marker>[];
  final issues = <SubtitleTimingIssue>[];
  Duration previous = start;
  var cursor = 0;
  while (cursor < text.length) {
    final open = text.indexOf('<', cursor);
    if (open < 0) break;
    if (open + 1 >= text.length) break;
    final first = text.codeUnitAt(open + 1);
    final numeric = first >= 48 && first <= 57;
    final close = text.indexOf('>', open + 1);
    final nested = text.indexOf('<', open + 1);
    if (close < 0 || nested >= 0 && nested < close) {
      if (numeric) {
        issues.add(
          SubtitleTimingIssue(
            'invalidInlineTimestamp',
            open,
            'Unclosed WebVTT timestamp',
          ),
        );
      }
      cursor = nested < 0 ? text.length : nested;
      continue;
    }
    cursor = close + 1;
    if (!numeric) continue;
    final value = _parseVttClock(text.substring(open + 1, close));
    if (value == null) {
      issues.add(
        SubtitleTimingIssue(
          'invalidInlineTimestamp',
          open,
          'Invalid WebVTT inline timestamp',
        ),
      );
    } else if (value <= previous || value >= end) {
      issues.add(
        SubtitleTimingIssue(
          'invalidInlineTimestampOrder',
          open,
          'Inline timestamp must increase strictly within the cue',
        ),
      );
    } else {
      markers.add(_Marker(open, cursor, text.substring(open, cursor), value));
      previous = value;
    }
  }

  if (issues.isNotEmpty || markers.isEmpty) return _unchanged(text, issues);
  final spans = <SubtitleTimingSpan>[];
  if (markers.first.begin > 0) {
    spans.add(
      _span(
        text,
        0,
        markers.first.begin,
        start: start,
        duration: markers.first.value - start,
      ),
    );
  }
  for (var i = 0; i < markers.length; i++) {
    final marker = markers[i];
    final next = i + 1 < markers.length ? markers[i + 1] : null;
    spans.add(
      _span(
        text,
        marker.begin,
        next?.begin ?? text.length,
        payloadStart: marker.end,
        marker: marker.raw,
        start: marker.value,
        duration: (next?.value ?? end) - marker.value,
      ),
    );
  }
  return SubtitleTimingResult._(text, spans, const []);
}

/// Split top-level ASS override tags only. Tags nested in a transform are
/// not karaoke syllable starts.
Iterable<String> _overrideTags(String text) sync* {
  var depth = 0;
  var start = -1;
  for (var i = 0; i < text.length; i++) {
    final c = text.codeUnitAt(i);
    if (c == 92 && depth == 0) {
      if (start >= 0) yield text.substring(start, i);
      start = i;
    } else if (c == 40) {
      depth++;
    } else if (c == 41 && depth > 0) {
      depth--;
    }
  }
  if (start >= 0) yield text.substring(start);
}

SubtitleTimingResult _readAssTiming(String text, Duration start, Duration end) {
  final markers = <_Marker>[];
  final issues = <SubtitleTimingIssue>[];
  var cursor = 0;
  var sum = Duration.zero;
  while (cursor < text.length) {
    final open = text.indexOf('{', cursor);
    if (open < 0) break;
    final close = text.indexOf('}', open + 1);
    if (close < 0) {
      if (_overrideTags(text.substring(open + 1)).any(_assTag.hasMatch)) {
        issues.add(
          SubtitleTimingIssue(
            'invalidKaraokeTag',
            open,
            'Unclosed ASS karaoke override block',
          ),
        );
      }
      break;
    }
    cursor = close + 1;
    final tags = _overrideTags(text.substring(open + 1, close))
        .where(_assTag.hasMatch)
        .toList();
    if (tags.isEmpty) continue;
    if (tags.length > 1) {
      issues.add(
        SubtitleTimingIssue(
          'ambiguousKaraokeTag',
          open,
          'Multiple karaoke markers in one override block',
        ),
      );
      continue;
    }
    final tag = tags.single;
    final match = _assTag.firstMatch(tag)!;
    if (match[1] == 'kt') {
      issues.add(
        SubtitleTimingIssue(
          'unsupportedKaraokeTag',
          open,
          'ASS absolute karaoke offset (kt) is not interpreted',
        ),
      );
      continue;
    }
    final digits = tag.substring(match.end).trim();
    final centiseconds = _digits.hasMatch(digits) ? int.tryParse(digits) : null;
    // Check against remaining duration before multiplying to avoid overflow.
    if (centiseconds == null ||
        centiseconds > (end - start - sum).inMilliseconds ~/ 10) {
      issues.add(
        SubtitleTimingIssue(
          'invalidKaraokeDuration',
          open,
          'Karaoke duration is invalid or extends outside the cue',
        ),
      );
      continue;
    }
    final duration = Duration(milliseconds: centiseconds * 10);
    markers.add(_Marker(open, cursor, tag, duration));
    sum += duration;
  }
  if (issues.isNotEmpty || markers.isEmpty) return _unchanged(text, issues);
  final spans = <SubtitleTimingSpan>[];
  if (markers.first.begin > 0) spans.add(_span(text, 0, markers.first.begin));
  var time = start;
  for (var i = 0; i < markers.length; i++) {
    final marker = markers[i];
    final next = i + 1 < markers.length ? markers[i + 1] : null;
    spans.add(
      _span(
        text,
        marker.begin,
        next?.begin ?? text.length,
        payloadStart: marker.end,
        marker: marker.raw,
        start: time,
        duration: marker.value,
      ),
    );
    time += marker.value;
  }
  return SubtitleTimingResult._(text, spans, const []);
}
