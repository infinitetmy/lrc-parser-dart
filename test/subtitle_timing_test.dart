import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void main() {
  final vtt = LyricsFormat.webvtt;
  final ass = LyricsFormat.ass;
  LyricsLine line(String text) => LyricsLine.cue(
    start: Duration(seconds: 1),
    duration: Duration(seconds: 4),
    text: text,
  );
  void lossless(SubtitleTimingResult result) {
    expect(result.spans.map((span) => span.raw).join(), result.source);
    var offset = 0;
    for (final span in result.spans) {
      expect(span.startOffset, offset);
      offset = span.endOffset;
      expect(span.raw, result.source.substring(span.startOffset, offset));
    }
    expect(offset, result.source.length);
  }

  test('WebVTT absolute spans, native markup, Unicode and empty spans', () {
    final source = '<i>😀先<00:02.000>次</i><00:03.000><00:04.000>';
    final cue = line(source);
    final result = cue.readSubtitleTiming(vtt);
    expect(result.isValid, isTrue);
    expect(cue.text, source);
    expect(cue.subtimestamps, isEmpty);
    expect(result.spans.map((s) => s.payload), ['<i>😀先', '次</i>', '', '']);
    expect(result.spans.map((s) => s.start!.inMilliseconds), [
      1000,
      2000,
      3000,
      4000,
    ]);
    expect(result.spans.map((s) => s.duration!.inMilliseconds), [
      1000,
      1000,
      1000,
      1000,
    ]);
    expect(result.spans[1].segment.timestamp!.start, Duration(seconds: 2));
    lossless(result);
  });

  test('WebVTT malformed/order/out-of-cue clocks are not guessed', () {
    for (final text in [
      'A<00:01.000>B',
      'A<00:05.000>B',
      'A<00:03.000>B<00:02.000>C',
      'A<00:02.000>B<00:02.000>C',
      'A<00:62.000>B',
      'A<00:02.00>B',
      'A<00:02.000',
      'A<00:02.000<i>B',
    ]) {
      final result = line(text).readSubtitleTiming(vtt);
      expect(result.isValid, isFalse, reason: text);
      expect(result.hasTiming, isFalse);
      lossless(result);
    }
  });

  test('ASS karaoke tags use centiseconds and preserve style/escapes', () {
    final source = r'Untimed{\i1\k20}日{\kf30}本{\K0}{\ko40}語\N!';
    final result = line(source).readSubtitleTiming(ass);
    expect(result.isValid, isTrue);
    expect(result.spans.map((s) => s.payload), [
      'Untimed',
      '日',
      '本',
      '',
      r'語\N!',
    ]);
    expect(result.spans.map((s) => s.start?.inMilliseconds), [
      null,
      1000,
      1200,
      1500,
      1500,
    ]);
    expect(result.spans.map((s) => s.duration?.inMilliseconds), [
      null,
      200,
      300,
      0,
      400,
    ]);
    expect(result.spans[1].marker, r'\k20');
    lossless(result);
  });

  test('ASS ignores nested transform tags and flags ambiguous timing', () {
    final result = line(r'{\t(\k20)}A{\k10}B').readSubtitleTiming(ass);
    expect(result.isValid, isTrue);
    expect(result.spans.first.start, isNull);
    expect(result.spans.last.start, Duration(seconds: 1));
    lossless(result);
    for (final text in [
      r'{\k401}A',
      r'{\k-1}A',
      r'{\k2.5}A',
      r'{\k}A',
      r'{\k10\kf20}A',
      r'{\kt50\k20}A',
      r'{\kt50}A',
      r'{\k20A',
    ]) {
      final invalid = line(text).readSubtitleTiming(ass);
      expect(invalid.isValid, isFalse, reason: text);
      expect(invalid.hasTiming, isFalse);
      lossless(invalid);
    }
  });

  test('no inline timing leaves text untouched', () {
    for (final format in [vtt, ass]) {
      final result = line('😀 <i>Example</i>').readSubtitleTiming(format);
      expect(result.isValid, isTrue);
      expect(result.hasTiming, isFalse);
      lossless(result);
    }
    expect(
      () => line('x').readSubtitleTiming(LyricsFormat.normal),
      throwsArgumentError,
    );
    final bad = LyricsLine.cue(
      start: Duration.zero,
      text: 'x',
    ).readSubtitleTiming(vtt);
    expect(bad.isValid, isFalse);
  });

  test('actual parsed subtitle raw rendering remains exactly unchanged', () {
    final source =
        'WEBVTT\r\n\r\n00:01.000 --> 00:05.000\r\n'
        '<b>日<00:02.000>本</b>\r\n';
    final parsed = parseLyrics(source, format: vtt);
    expect(parsed.diagnostics, isEmpty);
    final timing = parsed.lines.single.readSubtitleTiming(vtt);
    expect(timing.spans.last.start, Duration(seconds: 2));
    expect(readRawLyrics(source, format: vtt).toSource(), source);
    expect(convertLyrics(source, from: vtt, to: vtt).output, source);

    final native =
        '[Script Info]\nScriptType: v4.00+\n[Events]\n'
        'Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text\n'
        'Dialogue: 0,0:00:01.00,0:00:05.00,Default,,0,0,0,,'
        r'{\k20}日{\kf30}本';
    final a = parseLyrics(native, format: ass);
    expect(a.diagnostics, isEmpty);
    expect(
      a.lines.single.readSubtitleTiming(ass).spans.last.start,
      Duration(milliseconds: 1200),
    );
    expect(readRawLyrics(native, format: ass).toSource(), native);
    expect(convertLyrics(native, from: ass, to: ass).output, native);
  });
}
