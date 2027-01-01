part of 'lyrics.dart';

/// Selects which records ANTLR tokenizes and exposes in the result.
enum LyricsParseScope { all, metadataOnly, lyricsOnly }

/// A complete scan also finds metadata after timed lines. Header-only is
/// meaningful only for [LyricsParseScope.metadataOnly].
enum LyricsMetadataStrategy { completeScan, headerOnly }

final _recordStart = RegExp(r'\[(?:([A-Za-z_][A-Za-z_0-9-]*):|([0-9]+)[:,])');
final _looseStart = RegExp(r'^[ \t\uFEFF]*\[([A-Za-z_]|[0-9])');
final _qrcOpen =
    RegExp(r'^\s*(?:<\?xml[\s\S]*?\?>\s*)?<QrcInfos\b[\s\S]*?LyricContent="');
final _qrcClose = RegExp(r'"\s*/>\s*</LyricInfo>\s*</QrcInfos>');

class _Origin {
  final int line, col;
  _Origin(this.line, this.col);
}

// Assemble only selected spans. Each projected line maps back to its original
// source location. Skipped text never enters the lexer or diagnostic walker.
class _Projection {
  final String text;
  final List<_Origin> origins;
  _Projection(this.text, this.origins);

  void restore(CommonTokenStream stream) {
    stream.fill();
    for (final t in stream.getTokens()!) {
      if (t is! WritableToken) continue;
      final i = (t.line ?? 1) - 1;
      if (i >= 0 && i < origins.length) {
        t.line = origins[i].line;
        t.charPositionInLine = t.charPositionInLine + origins[i].col;
      }
    }
  }
}

_Projection _selectSource(String src, LyricsFormat format,
    LyricsParseScope scope, LyricsMetadataStrategy strategy) {
  final meta = scope == LyricsParseScope.metadataOnly;
  final header = meta && strategy == LyricsMetadataStrategy.headerOnly;
  final output = StringBuffer();
  final origins = <_Origin>[];
  int bodyStart = 0, bodyEnd = src.length;
  if (format == LyricsFormat.qrc) {
    final start = _qrcOpen.matchAsPrefix(src);
    if (start != null) {
      bodyStart = start.end;
      final close = src.indexOf(_qrcClose, bodyStart);
      if (close >= 0) bodyEnd = close;
    }
  }
  var row = 1;
  var pos = 0;
  while (pos < bodyEnd) {
    // Header-only must not walk even a very long first lyric body.
    if (header && pos >= bodyStart) {
      var p = pos;
      while (p < bodyEnd &&
          (_isSpace(src.codeUnitAt(p)) || src.codeUnitAt(p) == 0xfeff)) p++;
      if (p + 1 < bodyEnd &&
          src.codeUnitAt(p) == 91 &&
          src.codeUnitAt(p + 1) >= 48 &&
          src.codeUnitAt(p + 1) <= 57) break;
    }
    final nl = src.indexOf(_newline, pos);
    final end = nl < 0 || nl > bodyEnd ? bodyEnd : nl;
    final first = pos < bodyStart ? bodyStart : pos;
    if (first < end) {
      final str = src.substring(first, end);
      var last = 0;
      var col = _columnWidth(src, pos, first);
      bool? currentMeta;
      void finish(int stop) {
        if (currentMeta == meta && last < stop) {
          if (origins.isNotEmpty) output.write('\n');
          origins.add(_Origin(row, col));
          output.write(str.substring(last, stop));
        }
        col += _columnWidth(str, last, stop);
        last = stop;
      }

      bool stopped = false;
      // A malformed but recognizable leading tag still belongs to its scope.
      final loose = _looseStart.firstMatch(str);
      if (loose != null) {
        final c = loose[1]!.codeUnitAt(0);
        currentMeta = !(c >= 48 && c <= 57);
      }
      for (final m in _recordStart.allMatches(str)) {
        final isId = m[1] != null;
        if (currentMeta != isId) {
          finish(m.start);
          currentMeta = isId;
        }
        if (!isId && header) {
          stopped = true;
          break;
        }
      }
      if (stopped) break;
      finish(str.length);
    }
    if (end == bodyEnd) break;
    pos = end + 1;
    if (src.codeUnitAt(end) == 13 && pos < bodyEnd && src.codeUnitAt(pos) == 10)
      pos++;
    row++;
  }
  return _Projection(output.toString(), origins);
}
