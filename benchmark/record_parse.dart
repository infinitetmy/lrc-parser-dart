import 'dart:io';

import 'package:lrc_parser/lrc_parser.dart';

import 'model_signature.dart';

/// Run on authorized local input. Only counts, mode and timings are emitted.
void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln(
      'Usage: dart run benchmark/record_parse.dart FILE [normal|enhanced] [samples]',
    );
    exitCode = 2;
    return;
  }
  final src = File(args[0]).readAsStringSync();
  final format = args.length > 1 && args[1] == 'normal'
      ? LyricsFormat.normal
      : LyricsFormat.enhanced;
  final runs = args.length > 2 ? int.parse(args[2]) : 3;
  if (runs <= 0) {
    throw ArgumentError('samples must be positive');
  }
  print('Input UTF-16 units: ' + src.length.toString());
  for (final scope in [LyricsParseScope.all, LyricsParseScope.lyricsOnly]) {
    String? wanted;
    for (final strategy in LyricsParseStrategy.values) {
      final elapsed = <int>[];
      LyricsParseResult? actual;
      var entries = 0;
      for (var i = 0; i < runs; i++) {
        final sw = Stopwatch()..start();
        actual = parseLyrics(
          src,
          format: format,
          scope: scope,
          strategy: strategy,
        );
        // Ensure data extraction is measured, not delayed to lazy getters.
        entries = actual.entries.length;
        sw.stop();
        elapsed.add(sw.elapsedMicroseconds);
        final signature = modelSignature(actual);
        wanted ??= signature;
        if (signature != wanted) throw StateError('Model parity failure');
      }
      elapsed.sort();
      print(
        [
          scope,
          strategy,
          actual!.strategy,
          'median us',
          elapsed[elapsed.length ~/ 2],
          'entries',
          entries,
          'lines',
          actual.lines.length,
          'diagnostics',
          actual.diagnostics.length,
          'parity true',
        ].join(' '),
      );
    }
  }
}
