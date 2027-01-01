part of 'lyrics.dart';

final _newline = RegExp(r'[\r\n]');
final _lineClock = RegExp(r'\[([0-9]+):([0-9]+)\.([0-9]+)\]');
final _wordClock = RegExp(r'<([0-9]+):([0-9]+)\.([0-9]+)>');
bool _isSpace(int c) => c == 32 || c == 9;

// ANTLR columns count Unicode scalar values, not UTF-16 code units.
int _columnWidth(String s, int start, int end) {
  var width = 0;
  for (var i = start; i < end; i++, width++) {
    final c = s.codeUnitAt(i);
    if (c >= 0xd800 && c <= 0xdbff && i + 1 < end) {
      final low = s.codeUnitAt(i + 1);
      if (low >= 0xdc00 && low <= 0xdfff) i++;
    }
  }
  return width;
}

LyricsTimestamp _scanClock(Match m, int row, int col) {
  final min = int.tryParse(m[1]!);
  final sec = int.tryParse(m[2]!);
  final fraction = m[3]!;
  final micros = int.parse(fraction.length >= 6
      ? fraction.substring(0, 6)
      : fraction.padRight(6, '0'));
  return LyricsTimestamp._scanned(
      row,
      col,
      m[0]!,
      min == null || sec == null || sec >= 60
          ? null
          : Duration(minutes: min, seconds: sec, microseconds: micros));
}

/// A lazy, non-validating reader for well-formed normal and enhanced LRC.
/// For malformed/merged lines, diagnostics or other formats use [parseLyrics].
class LyricsScanner {
  final String source;
  final LyricsFormat format;

  LyricsScanner(this.source, {this.format = LyricsFormat.enhanced}) {
    if (format != LyricsFormat.normal && format != LyricsFormat.enhanced) {
      throw ArgumentError.value(
          format, 'format', 'Expected normal or enhanced LRC');
    }
  }

  /// Physical lines are consumed only as the iterator advances.
  Iterable<LyricsLine> get lines sync* {
    var start = 0;
    var row = 1;
    while (start < source.length) {
      final next = source.indexOf(_newline, start);
      final end = next < 0 ? source.length : next;
      var pos = start;
      while (pos < end &&
          (_isSpace(source.codeUnitAt(pos)) ||
              source.codeUnitAt(pos) == 0xfeff)) pos++;
      final first = _lineClock.matchAsPrefix(source, pos);
      if (first != null) {
        final lineColumn = pos - start;
        final times = <LyricsTimestamp>[_scanClock(first, row, lineColumn)];
        pos = first.end;
        while (pos < end) {
          var afterSpace = pos;
          while (afterSpace < end && _isSpace(source.codeUnitAt(afterSpace))) {
            afterSpace++;
          }
          final clock = _lineClock.matchAsPrefix(source, afterSpace);
          if (clock == null) break;
          times.add(_scanClock(clock, row, afterSpace - start));
          pos = clock.end;
        }
        final parts = <LyricsSegment>[];
        final body = source.substring(pos, end);
        var from = 0;
        var col = pos - start;
        LyricsTimestamp? pending;
        if (format == LyricsFormat.enhanced) {
          for (final mark in _wordClock.allMatches(body)) {
            final text = body.substring(from, mark.start);
            if (text.isNotEmpty || pending != null) {
              parts.add(LyricsSegment._(text, pending));
            }
            col += _columnWidth(body, from, mark.start);
            pending = _scanClock(mark, row, col);
            col += mark.end - mark.start; // ASCII clock.
            from = mark.end;
          }
        }
        if (from < body.length || pending != null) {
          parts.add(LyricsSegment._(body.substring(from), pending));
        }
        yield LyricsLine._scanned(row, lineColumn, times, parts);
      }
      if (next < 0) break;
      start = next + 1;
      if (source.codeUnitAt(next) == 13 &&
          start < source.length &&
          source.codeUnitAt(start) == 10) start++;
      row++;
    }
  }
}
