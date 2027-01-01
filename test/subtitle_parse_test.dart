import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void main() {
  test('SRT detects indexed multiline CRLF, BOM and explicit intervals', () {
    const source = '\uFEFF1\r\n00:00:01,050 --> 00:00:03,200 X1:10 X2:90\r\n'
        '日本語🎧\r\n2027\r\n\r\n2\r\n00:00:04,000 --> 00:00:05,000\r\nOther';
    expect(detectLyricsFormat(source), LyricsFormat.srt);
    final result = parseLyrics(source,
        format: LyricsFormat.srt, strategy: LyricsParseStrategy.recordLocal);
    expect(result.strategy, LyricsParseStrategy.document);
    expect(result.diagnostics, isEmpty);
    expect(result.contexts('cue').length, 2);
    final first = result.lines.first;
    expect(first.text, '日本語🎧\n2027');
    expect(first.line, 1);
    expect(first.attributes['cue.identifier'], '1');
    expect(first.attributes['cue.settings'], 'X1:10 X2:90');
    final stamp = first.timestamps.single;
    expect([stamp.line, stamp.column], [2, 0]);
    expect(stamp.start, const Duration(milliseconds: 1050));
    expect(stamp.duration, const Duration(milliseconds: 2150));
    expect(stamp.end, const Duration(milliseconds: 3200));
    expect(result.subtimestamps, isEmpty);
    final metadata = parseLyrics('not SRT',
        format: LyricsFormat.srt, scope: LyricsParseScope.metadataOnly);
    expect(metadata.entries, isEmpty);
    expect(metadata.diagnostics, isEmpty);
  });

  test('SRT invalid clocks, intervals and structure are reported', () {
    final invalid = parseLyrics('0\n00:00:60,000 --> 00:00:01,000\nBad',
        format: LyricsFormat.srt);
    expect(invalid.diagnostics.map((d) => d.code),
        containsAll(['invalidCueIndex', 'invalidCueTimestamp']));
    final reversed = detectAbnormalities(
        '1\n00:00:03,000 --> 00:00:02,000\nBad',
        format: LyricsFormat.srt);
    expect(reversed.single.code, 'invalidCueInterval');
    expect(reversed.single.line, 2);
    expect(
        detectAbnormalities('1\n00:zero --> 2\nBad', format: LyricsFormat.srt),
        isNotEmpty);
    expect(
        detectAbnormalities(
            '1\n00:00:01,000 --> 00:00:02,000\nA\n'
            '2\n00:00:02,000 --> 00:00:03,000\nB',
            format: LyricsFormat.srt),
        isNotEmpty);
  });

  test('WebVTT preserves header, blocks, multiline, cue ID and settings', () {
    const src =
        'WEBVTT Demo title\nLanguage: ja\n\nSTYLE\n::cue { color: lime }\n\n'
        'REGION\nid:demo\n\nnote-id\n00:01.000 --> 00:03.500 align:start\n'
        '<v Speaker>日本語\nSecond line\n\nNOTE after cue\nRaw comment\n\n'
        '00:00:04.000 --> 00:00:05.000\nLast';
    expect(detectLyricsFormat(src), LyricsFormat.webvtt);
    final result = parseLyrics(src, format: LyricsFormat.webvtt);
    expect(result.diagnostics, isEmpty);
    expect(result.lines.length, 2);
    expect(result.lines.first.text, '<v Speaker>日本語\nSecond line');
    expect(result.lines.first.attributes,
        {'cue.identifier': 'note-id', 'cue.settings': 'align:start'});
    expect(result.lines.first.timestamps.single.duration,
        const Duration(milliseconds: 2500));
    expect(result.metadata.map((m) => m.key), [
      'webvtt.header',
      'webvtt.header',
      'webvtt.block',
      'webvtt.block',
      'webvtt.block'
    ]);
    expect(result.metadata.last.value, 'NOTE after cue\nRaw comment');
    final header = parseLyrics(src,
        format: LyricsFormat.webvtt,
        scope: LyricsParseScope.metadataOnly,
        metadataStrategy: LyricsMetadataStrategy.headerOnly);
    expect(header.lines, isEmpty);
    expect(header.metadata.length, 4);
    final body = parseLyrics(src,
        format: LyricsFormat.webvtt, scope: LyricsParseScope.lyricsOnly);
    expect(body.metadata, isEmpty);
    expect(body.lines.map((l) => l.text), result.lines.map((l) => l.text));
  });

  test('WebVTT catches bad interval/order and misplaced style', () {
    const src = 'WEBVTT\n\n00:03.000 --> 00:04.000\nA\n\nSTYLE\n'
        '::cue { color: red }\n\n00:01.000 --> 00:00.500\nB';
    final result = parseLyrics(src, format: LyricsFormat.webvtt);
    expect(
        result.diagnostics.map((d) => d.code),
        containsAll(
            ['invalidVttBlockOrder', 'invalidCueInterval', 'invalidCueOrder']));
    expect(
        detectAbnormalities('WEBVTT\n\nbroken --> 00:02.000\nA',
            format: LyricsFormat.webvtt),
        isNotEmpty);
  });

  test('ASS recognizes declared field order and preserves commas and controls',
      () {
    const src =
        '[Script Info]\nTitle: Test\n[V4+ Styles]\nFormat: Name, Fontname\n'
        'Style: Default, Arial\n[Events]\n'
        'Format: Layer, End, Start, Style, Name, Text\n'
        'Dialogue: 0,0:00:03.50,0:00:01.20,Default,Tom,{\\k20}歌,字\\NTwo\n'
        'Comment: preserve, this';
    expect(detectLyricsFormat(src), LyricsFormat.ass);
    final result = parseLyrics(src, format: LyricsFormat.ass);
    expect(result.diagnostics, isEmpty);
    final line = result.lines.single;
    expect(line.text, r'{\k20}歌,字\NTwo');
    expect(line.attributes['ass.style'], 'Default');
    expect(line.attributes['ass.name'], 'Tom');
    expect(line.attributes['ass.layer'], '0');
    expect(line.timestamps.single.start, const Duration(milliseconds: 1200));
    expect(line.timestamps.single.duration, const Duration(milliseconds: 2300));
    expect(line.timestamps.single.line, 8);
    expect(line.timestamps.single.column, 23);
    expect(result.metadata.last.key, 'ass.comment');
    final only = parseLyrics(src,
        format: LyricsFormat.ass, scope: LyricsParseScope.lyricsOnly);
    expect(only.metadata, isEmpty);
    expect(only.lines.single.text, line.text);
    final meta = parseLyrics(src,
        format: LyricsFormat.ass,
        scope: LyricsParseScope.metadataOnly,
        metadataStrategy: LyricsMetadataStrategy.headerOnly);
    expect(meta.lines, isEmpty);
    expect(meta.metadata.any((m) => m.key == 'ass.comment'), isFalse);
  });

  test('SSA Marked field and arbitrary comma text survive', () {
    const src = '[Script Info]\nScriptType: v4.00\n[V4 Styles]\n[Events]\n'
        'Format: Marked, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text\n'
        'Dialogue: Marked=0,0:00:01.00,0:00:02.00,Default,,0000,0000,0000,,A, B';
    final result = parseLyrics(src, format: LyricsFormat.ass);
    expect(result.diagnostics, isEmpty);
    expect(result.lines.single.attributes['ass.marked'], 'Marked=0');
    expect(result.lines.single.text, 'A, B');
    expect(result.lines.single.timestamps.single.duration,
        const Duration(seconds: 1));
  });

  test('ASS refuses undeclared or incomplete event layouts', () {
    for (final src in [
      '[Events]\nDialogue: 0,0:00:01.00,0:00:02.00,A',
      '[Events]\nFormat: Start, Text, End\nDialogue: 0:00:01.00,A,0:00:02.00',
      '[Events]\nFormat: Start, End, Text\nDialogue: 0:00:01.00,0:00:02.00',
      '[Events]\nFormat: Start, End, Text\nDialogue: 0:00:60.00,0:01:02.00,A',
      '[Script Info]\nDialogue: 0,0:00:01.00,0:00:02.00,A',
    ]) {
      final result = parseLyrics(src, format: LyricsFormat.ass);
      expect(result.diagnostics, isNotEmpty);
    }
  });
}
