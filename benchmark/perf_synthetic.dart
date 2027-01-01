import 'package:lrc_parser/lrc_parser.dart';
import '../benchmark/model_signature.dart';

String makeSource(int n, bool enhanced, int errors) {
  return List.generate(n, (i) {
    final m = i ~/ 60, s = i % 60;
    final stamp = '$m:$s.00';
    if (errors > 0 && i % (n ~/ errors) == n ~/ errors ~/ 2) {
      if (i % 2 == 0) return '[$m:65.00]invalid';
      return '[$stamp]joined[$m:$s.20]second';
    }
    return '[$stamp]' +
        (enhanced
            ? '<$m:$s.00>日本語 <$m:$s.20>example<$m:$s.80>'
            : 'Japanese example text 日本語');
  }).join('\n');
}

void main(List<String> args) {
  final count = int.parse(args.first);
  for (final format in [LyricsFormat.normal, LyricsFormat.enhanced]) {
    for (final damaged in [0, 1, 10]) {
      final source =
          makeSource(count, format == LyricsFormat.enhanced, damaged);
      final times = <int>[];
      String? wanted;
      LyricsParseResult? result;
      for (var i = 0; i < 4; i++) {
        final sw = Stopwatch()..start();
        result = parseLyrics(source,
            format: format, strategy: LyricsParseStrategy.recordLocal);
        final entries = result.entries.length;
        sw.stop();
        if (i > 0) times.add(sw.elapsedMicroseconds);
        final signature = modelSignature(result);
        wanted ??= signature;
        if (wanted != signature || entries < count - damaged) {
          throw StateError('Model parity failure');
        }
      }
      times.sort();
      print([
        format,
        'damaged',
        damaged,
        result!.strategy,
        'median_ms',
        times[1] / 1000,
        'lines',
        result.lines.length,
        'diagnostics',
        result.diagnostics.length
      ].join(' '));
    }
  }
}
