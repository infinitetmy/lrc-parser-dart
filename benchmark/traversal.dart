import 'dart:io';
import 'package:lrc_parser/lrc_parser.dart';

/// Pass a local normal/enhanced LRC path. Nothing is uploaded or printed
/// except timings and counts. Three warm-ups precede five measured samples.
void main(List<String> args) {
  final src = args.isNotEmpty
      ? File(args.first).readAsStringSync()
      : List.generate(500, (i) {
          final m = i ~/ 60, s = (i % 60).toString().padLeft(2, '0');
          return '[$m:$s.00]sample <$m:$s.50>$i';
        }).join('\n');
  final index = LyricsTimeline.fromSource(src);
  final starts = LyricsScanner(src)
      .lines
      .expand((l) => l.timestamps)
      .map((t) => t.start)
      .whereType<Duration>()
      .toList()
        ..sort();
  final points = [
    for (final start in starts)
      for (var i = 0; i < 8; i++) start + Duration(milliseconds: 10 * i)
  ]..sort();
  final seeks = points.reversed.toList();
  print(
      '${src.length} UTF-16 units; ${index.length} cues; ${points.length} positions');
  void bench(String name, int Function() f) {
    final samples = <int>[];
    var value = 0;
    for (var i = 0; i < 8; i++) {
      final sw = Stopwatch()..start();
      value = f();
      sw.stop();
      if (i >= 3) samples.add(sw.elapsedMicroseconds);
    }
    samples.sort();
    print('$name: median ${samples[2]} us (result $value)');
  }

  bench('ANTLR full traversal', () => parseLyrics(src).lines.length);
  bench(
      'metadata complete',
      () => parseLyrics(src, scope: LyricsParseScope.metadataOnly)
          .metadata
          .length);
  bench(
      'metadata header',
      () => parseLyrics(src,
              scope: LyricsParseScope.metadataOnly,
              metadataStrategy: LyricsMetadataStrategy.headerOnly)
          .metadata
          .length);
  bench('lyrics only',
      () => parseLyrics(src, scope: LyricsParseScope.lyricsOnly).lines.length);
  bench('scanner full traversal', () => LyricsScanner(src).lines.length);
  bench('scanner first', () => LyricsScanner(src).lines.take(1).length);
  bench('index construction', () => LyricsTimeline.fromSource(src).length);
  bench('indexed backward seeks (line)',
      () => seeks.where((p) => index.at(p) != null).length);
  bench('indexed playback (line + word)', () {
    var n = 0;
    for (final p in points) {
      if (index.at(p) != null) n++;
      if (index.wordAt(p) != null) n++;
    }
    return n;
  });
  bench('cursor playback (line + word)', () {
    final c = index.cursor();
    var n = 0;
    for (final p in points) {
      if (c.update(p) != null) n++;
      if (c.word != null) n++;
    }
    return n;
  });
}
