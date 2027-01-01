import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

const sources = <LyricsFormat, String>{
  LyricsFormat.normal: '[ti:Fixture]\n[offset:-5]\n[0:01.00]Test',
  LyricsFormat.enhanced:
      '[ti:Fixture]\n[offset:-5]\n[0:01.00]<0:01.00>Te<0:01.50>st',
  LyricsFormat.walaoke: '[ti:Fixture]\n[offset:-5]\n[0:01.00]M:Test',
  LyricsFormat.qrc:
      '[ti:Fixture]\n[offset:-5]\n[1000,1000]Te(1000,500)st(1500,500)',
  LyricsFormat.krc:
      '[ti:Fixture]\n[offset:-5]\n[1000,1000]<0,500,0>Te<500,500,0>st',
};

void main() {
  for (final from in sources.keys) {
    for (final to in sources.keys) {
      test('$from to $to', () {
        final source = sources[from]!;
        final result = convertLyrics(
          source,
          from: from,
          to: to,
          lossPolicy: LyricsLossPolicy.allow,
          lineDuration: (_, __) => const Duration(seconds: 1),
          wordDuration: (_, __, ___) => const Duration(milliseconds: 500),
          krcWordFlag: 0,
        );
        expect(
          result.isSuccess,
          isTrue,
          reason: result.issues.map((i) => i.message).join('; '),
        );
        final parsed = parseLyrics(result.output!, format: to);
        expect(parsed.diagnostics, isEmpty);
        expect(parsed.lines.single.text, 'Test');
        expect(
          parsed.lines.single.timestamps.single.start,
          const Duration(seconds: 1),
        );
        expect(parsed.metadata.map((m) => [m.key, m.value]), [
          ['ti', 'Fixture'],
          ['offset', '-5'],
        ]);
      });
    }
  }

  test('strict loss and missing timings fail with source coordinates', () {
    final loss = convertLyrics(
      sources[LyricsFormat.enhanced]!,
      from: LyricsFormat.enhanced,
      to: LyricsFormat.normal,
    );
    expect(loss.output, isNull);
    expect(
      loss.issues.single.code,
      LyricsConversionIssueCode.droppedWordTiming,
    );
    expect(loss.issues.single.line, 3);
    final missing = convertLyrics(
      sources[LyricsFormat.normal]!,
      from: LyricsFormat.normal,
      to: LyricsFormat.qrc,
      lossPolicy: LyricsLossPolicy.allow,
    );
    expect(missing.output, isNull);
    expect(
      missing.issues.single.code,
      LyricsConversionIssueCode.missingLineDuration,
    );
    final missingWords = convertLyrics(
      sources[LyricsFormat.enhanced]!,
      from: LyricsFormat.enhanced,
      to: LyricsFormat.qrc,
      lineDuration: (_, __) => const Duration(seconds: 1),
    );
    expect(missingWords.output, isNull);
    expect(
      missingWords.issues.single.code,
      LyricsConversionIssueCode.missingWordDuration,
    );
  });

  test('explicitly resolved repeated clocks shift word timing', () {
    final converted = convertLyrics(
      '[0:01.00][0:02.00]<0:01.20>Word',
      from: LyricsFormat.enhanced,
      to: LyricsFormat.krc,
      lineDuration: (_, __) => const Duration(seconds: 1),
      wordDuration: (_, __, ___) => const Duration(milliseconds: 500),
      krcWordFlag: 3,
    );
    expect(
      converted.isSuccess,
      isTrue,
      reason: converted.issues.map((i) => i.message).join('; '),
    );
    final parsed = parseLyrics(converted.output!, format: LyricsFormat.krc);
    expect(parsed.lines.length, 2);
    expect(parsed.subtimestamps.map((t) => t.start?.inMilliseconds), [
      1200,
      2200,
    ]);
    expect(parsed.subtimestamps.map((t) => t.offset?.inMilliseconds), [
      200,
      200,
    ]);
    expect(parsed.subtimestamps.map((t) => t.flag), [3, 3]);
  });

  test('precision and flag losses require explicit permission', () {
    final r = convertLyrics(
      '[0:01.123456]x',
      from: LyricsFormat.normal,
      to: LyricsFormat.qrc,
      lineDuration: (_, __) => const Duration(seconds: 1),
    );
    expect(r.output, isNull);
    expect(r.issues.first.code, LyricsConversionIssueCode.precisionLoss);
    final flag = convertLyrics(
      sources[LyricsFormat.qrc]!,
      from: LyricsFormat.qrc,
      to: LyricsFormat.krc,
    );
    expect(flag.output, isNull);
    expect(flag.issues.first.code, LyricsConversionIssueCode.missingKrcFlag);
    final reverse = convertLyrics(
      sources[LyricsFormat.krc]!,
      from: LyricsFormat.krc,
      to: LyricsFormat.qrc,
    );
    expect(reverse.output, isNull);
    expect(reverse.issues.first.code, LyricsConversionIssueCode.droppedKrcFlag);
  });

  test('malformed source and target delimiter conflict rejected', () {
    final malformed = convertLyrics(
      '[0:60.00]x',
      from: LyricsFormat.normal,
      to: LyricsFormat.enhanced,
    );
    expect(malformed.output, isNull);
    expect(
      malformed.issues.first.code,
      LyricsConversionIssueCode.invalidSource,
    );
    final delimiter = convertLyrics(
      '[0:01.00]<0:01.20>literal',
      from: LyricsFormat.normal,
      to: LyricsFormat.enhanced,
    );
    expect(delimiter.output, isNull);
    expect(
      delimiter.issues.first.code,
      LyricsConversionIssueCode.outputMismatch,
    );
  });
  test('overlap, allowed precision loss and resolver failure are explicit', () {
    final overlap = convertLyrics(
      '[1000,2000]A\n[1500,1000]B',
      from: LyricsFormat.qrc,
      to: LyricsFormat.normal,
      lossPolicy: LyricsLossPolicy.allow,
    );
    expect(overlap.isSuccess, isTrue);
    expect(
      overlap.issues.any(
        (i) => i.code == LyricsConversionIssueCode.overlappingIntervals,
      ),
      isTrue,
    );
    expect(
      overlap.issues.every(
        (i) => i.severity == LyricsConversionSeverity.warning,
      ),
      isTrue,
    );
    final rounded = convertLyrics(
      '[0:01.123456]x',
      from: LyricsFormat.normal,
      to: LyricsFormat.krc,
      lineDuration: (_, __) => const Duration(milliseconds: 1000),
      lossPolicy: LyricsLossPolicy.allow,
    );
    expect(rounded.isSuccess, isTrue);
    expect(
      parseLyrics(
        rounded.output!,
        format: LyricsFormat.krc,
      ).timestamps.single.start!.inMicroseconds,
      1123000,
    );
    expect(rounded.issues.single.code, LyricsConversionIssueCode.precisionLoss);
    final failed = convertLyrics(
      '[0:01.00]x',
      from: LyricsFormat.normal,
      to: LyricsFormat.krc,
      lineDuration: (_, __) => throw StateError('resolver unavailable'),
    );
    expect(failed.output, isNull);
    expect(failed.issues.first.code, LyricsConversionIssueCode.resolverFailure);
  });
  test('identity refuses invalid source timing and preserves valid source', () {
    const large = '[9223372036854775807:00.00]x';
    final invalid = convertLyrics(
      large,
      from: LyricsFormat.normal,
      to: LyricsFormat.normal,
    );
    expect(invalid.output, isNull);
    expect(
      invalid.issues.any(
        (i) =>
            i.code == LyricsConversionIssueCode.invalidTiming ||
            i.code == LyricsConversionIssueCode.invalidSource,
      ),
      isTrue,
    );
    const original = '[ti:A]\r\n[0:01.20]x';
    expect(
      convertLyrics(
        original,
        from: LyricsFormat.normal,
        to: LyricsFormat.normal,
      ).output,
      original,
    );
  });
}
