import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';
import 'conversion_test.dart' show sources;

const subtitles = <LyricsFormat, String>{
  LyricsFormat.srt: '7\n00:00:01,000 --> 00:00:02,000\nTest\n',
  LyricsFormat.webvtt: 'WEBVTT\n\ncue-7\n00:00:01.000 --> 00:00:02.000\nTest\n',
  LyricsFormat.ass:
      '[Events]\nFormat: Start, End, Text\nDialogue: 0:00:01.00,0:00:02.00,Test',
};

void main() {
  final inputs = {...sources, ...subtitles};
  for (final from in inputs.keys) {
    for (final to in inputs.keys) {
      if (!subtitles.containsKey(from) && !subtitles.containsKey(to)) continue;
      test('$from to $to', () {
        final result = convertLyrics(inputs[from]!,
            from: from,
            to: to,
            lossPolicy: LyricsLossPolicy.allow,
            lineDuration: (_, __) => const Duration(seconds: 1),
            wordDuration: (_, __, ___) => const Duration(milliseconds: 500),
            krcWordFlag: 0);
        expect(result.isSuccess, isTrue,
            reason: result.issues
                .map((i) => i.code.toString() + ': ' + i.message)
                .join('; '));
        final parsed = parseLyrics(result.output!, format: to);
        expect(parsed.diagnostics, isEmpty);
        expect(parsed.lines.single.text, 'Test');
        expect(parsed.lines.single.timestamps.single.start,
            const Duration(seconds: 1));
        if (subtitles.containsKey(to)) {
          expect(parsed.lines.single.timestamps.single.duration,
              const Duration(seconds: 1));
        }
      });
    }
  }
  test('subtitle end required and ASS centisecond rounding reported', () {
    final missing = convertLyrics('[0:1.00]Hello',
        from: LyricsFormat.normal, to: LyricsFormat.srt);
    expect(missing.output, isNull);
    expect(missing.issues.single.code,
        LyricsConversionIssueCode.missingLineDuration);
    final precision = convertLyrics('1\n00:00:01,007 --> 00:00:02,009\nText',
        from: LyricsFormat.srt,
        to: LyricsFormat.ass,
        lossPolicy: LyricsLossPolicy.allow);
    expect(precision.isSuccess, isTrue);
    expect(
        precision.issues
            .any((i) => i.code == LyricsConversionIssueCode.precisionLoss),
        isTrue);
    final p = parseLyrics(precision.output!, format: LyricsFormat.ass);
    expect(p.timestamps.single.start!.inMilliseconds, 1000);
    expect(p.timestamps.single.duration!.inMilliseconds, 1000);
  });
  test('subtitle identifiers, attributes and multiline are explicit', () {
    const srt = '7\n00:00:01,000 --> 00:00:02,000\nA\nB';
    final vtt =
        convertLyrics(srt, from: LyricsFormat.srt, to: LyricsFormat.webvtt);
    expect(vtt.isSuccess, isTrue);
    final parsed = parseLyrics(vtt.output!, format: LyricsFormat.webvtt);
    expect(parsed.lines.single.attributes['cue.identifier'], '7');
    expect(parsed.lines.single.text, 'A\nB');
    final strict =
        convertLyrics(srt, from: LyricsFormat.srt, to: LyricsFormat.normal);
    expect(strict.output, isNull);
    final lossy = convertLyrics(srt,
        from: LyricsFormat.srt,
        to: LyricsFormat.normal,
        lossPolicy: LyricsLossPolicy.allow);
    expect(lossy.isSuccess, isTrue);
    expect(
        lossy.issues
            .any((i) => i.code == LyricsConversionIssueCode.flattenedText),
        isTrue);
    expect(
        parseLyrics(lossy.output!, format: LyricsFormat.normal)
            .lines
            .single
            .text,
        'A B');
  });
  test(
      'ASS hard line breaks convertible; karaoke controls not silently flattened',
      () {
    final ass =
        '[Events]\nFormat: Start, End, Text\nDialogue: 0:00:01.00,0:00:02.00,A' +
            r'\N' +
            'B';
    final result = convertLyrics(ass,
        from: LyricsFormat.ass,
        to: LyricsFormat.srt,
        lossPolicy: LyricsLossPolicy.allow);
    expect(result.isSuccess, isTrue);
    expect(
        parseLyrics(result.output!, format: LyricsFormat.srt).lines.single.text,
        'A\nB');
    final styled = ass.replaceAll(r'A\NB', r'{\k20}AB');
    final unsupported = convertLyrics(styled,
        from: LyricsFormat.ass,
        to: LyricsFormat.webvtt,
        lossPolicy: LyricsLossPolicy.allow);
    expect(unsupported.output, isNull);
    expect(
        unsupported.issues
            .any((i) => i.code == LyricsConversionIssueCode.unsupportedMarkup),
        isTrue);
  });
  test('SRT cue duration collapse after ASS rounding is an error', () {
    final result = convertLyrics('1\n00:00:01,001 --> 00:00:01,009\nX',
        from: LyricsFormat.srt,
        to: LyricsFormat.ass,
        lossPolicy: LyricsLossPolicy.allow);
    expect(result.output, isNull);
    expect(
        result.issues
            .any((i) => i.code == LyricsConversionIssueCode.invalidTiming),
        isTrue);
  });
}
