import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void main() {
  test('complete scan, header-only and lyrics-only use disjoint trees', () {
    const src = '\uFEFF[ti:A]\r\n[0:60.00]<0:01.00>x\r[ar:late]\n[offset:oops]';
    final ids = parseLyrics(src, scope: LyricsParseScope.metadataOnly);
    expect(ids.metadata.map((m) => m.key), ['ti', 'ar', 'offset']);
    expect(ids.diagnostics.map((d) => [d.code, d.line, d.column]), [
      ['invalidOffset', 4, 8]
    ]);
    expect(ids.lines, isEmpty);
    expect(ids.contexts('timedLine'), isEmpty);
    expect(ids.parser.tokenStream.size,
        lessThan(parseLyrics(src).parser.tokenStream.size));
    final header = parseLyrics(src,
        scope: LyricsParseScope.metadataOnly,
        metadataStrategy: LyricsMetadataStrategy.headerOnly);
    expect(header.metadata.single.key, 'ti');
    expect(header.diagnostics, isEmpty);
    final body = parseLyrics(src, scope: LyricsParseScope.lyricsOnly);
    expect(body.metadata, isEmpty);
    expect(body.contexts('idLine'), isEmpty);
    expect(body.lines.single.text, 'x');
    expect(body.diagnostics.map((d) => [d.code, d.line, d.column]), [
      ['invalidSeconds', 2, 3]
    ]);
    expect(body.subtimestamps.single.start, const Duration(seconds: 1));
    expect(
        parseLyrics(src,
                format: LyricsFormat.normal, scope: LyricsParseScope.lyricsOnly)
            .lines
            .single
            .text,
        '<0:01.00>x');
  });
  test(
      'merged categories retain original Unicode columns and stop at the first lyric',
      () {
    const src = '[ti:🎧][0:01.0]v[offset:bad]\n[ar:late]';
    final m = parseLyrics(src, scope: LyricsParseScope.metadataOnly);
    expect(m.metadata.map((e) => [e.key, e.line, e.column]), [
      ['ti', 1, 0],
      ['offset', 1, 15],
      ['ar', 2, 0]
    ]);
    expect(m.diagnostics.single.column, 23);
    expect(
        parseLyrics(src,
                scope: LyricsParseScope.metadataOnly,
                metadataStrategy: LyricsMetadataStrategy.headerOnly)
            .metadata
            .single
            .key,
        'ti');
    final l = parseLyrics(src, scope: LyricsParseScope.lyricsOnly).lines.single;
    expect([l.column, l.text], [6, 'v']);
  });
  test('scopes support wrapped QRC, decoded KRC and Walaoke', () {
    const q =
        '<?xml version="1.0"?>\r\n<QrcInfos><LyricInfo><Lyric_1 LyricContent="[ti:A]\r\n[100,200]a(100,200)" />\n</LyricInfo></QrcInfos>';
    final qbody = parseLyrics(q,
        format: LyricsFormat.qrc, scope: LyricsParseScope.lyricsOnly);
    expect(
        qbody.subtimestamps.single.duration, const Duration(milliseconds: 200));
    expect(qbody.lines.single.line, 3);
    expect(qbody.lines.single.text, 'a');
    expect(
        parseLyrics(q,
                format: LyricsFormat.qrc, scope: LyricsParseScope.metadataOnly)
            .metadata
            .single
            .line,
        2);
    final k = parseLyrics('[language:e30=]\n[100,500]<10,200,0>x',
        format: LyricsFormat.krc, scope: LyricsParseScope.lyricsOnly);
    expect(k.subtimestamps.single.start, const Duration(milliseconds: 110));
    expect(
        parseLyrics('[ti:Y]\n[0:01.00]F: hi',
                format: LyricsFormat.walaoke,
                scope: LyricsParseScope.lyricsOnly)
            .lines
            .single
            .singer,
        'F:');
  });
  test('only the requested malformed sections report diagnostics', () {
    const s = '[ti:missing\n[0:00.00]good\n[ar:OK]\n[00:]';
    final ids = parseLyrics(s, scope: LyricsParseScope.metadataOnly);
    expect(ids.diagnostics.map((d) => d.line), [1]);
    final body = parseLyrics(s, scope: LyricsParseScope.lyricsOnly);
    expect(body.diagnostics.map((d) => d.line), [4]);
    for (final scope in LyricsParseScope.values) {
      expect(parseLyrics('', scope: scope).entries, isEmpty);
    }
  });
}
