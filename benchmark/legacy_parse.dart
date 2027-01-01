import 'dart:convert';
import 'dart:io';

import 'package:lrc_parser/lrc_parser.dart';

// Synthetic fixtures keep this benchmark reproducible and do not need any
// music or private transcript files. The enhanced case includes simultaneous
// starts and explicit empty terminal clocks.
String _clock(int milliseconds) {
  String pad(int n) => n.toString().padLeft(2, '0');
  return '${pad(milliseconds ~/ 60000)}:'
      '${pad(milliseconds ~/ 1000 % 60)}.'
      '${pad(milliseconds % 1000 ~/ 10)}';
}

String _source(int count, bool enhanced) {
  final result = StringBuffer()
    ..writeln('[ti:Synthetic Benchmark]')
    ..writeln('[ar:Generated Speaker]')
    ..writeln('[al:Test Album]')
    ..writeln('[by:Local Fixture]')
    ..writeln('[offset:0]');
  for (var i = 0; i < count; i++) {
    final start = (i + 1) * 1000;
    result.write('[${_clock(start)}]');
    final words = ['区画$i', '検証', '朝🌱', '完了'];
    if (enhanced) {
      final times = [
        start,
        start + 250,
        start + (i % 10 == 0 ? 250 : 500),
        start + 750
      ];
      for (var j = 0; j < words.length; j++) {
        result.write('<${_clock(times[j])}>${words[j]}');
      }
      result.write('<${_clock(start + 950)}>');
    } else {
      result.write(words.join());
    }
    result.writeln();
  }
  return result.toString();
}

void main(List<String> args) {
  final count = args.isEmpty ? 1000 : int.tryParse(args.first);
  final repeats = args.length < 2 ? 5 : int.tryParse(args[1]);
  if (count == null || count <= 0 || repeats == null || repeats <= 0) {
    stderr
        .writeln('Usage: dart run benchmark/legacy_parse.dart [lines] [runs]');
    exitCode = 64;
    return;
  }
  var checksum = 0;
  for (final enhanced in [false, true]) {
    final source = _source(count, enhanced);
    // Read all result data, not only the method's return value.
    final durations = <double>[];
    var words = 0, terminals = 0;
    for (var run = -2; run < repeats; run++) {
      final stopwatch = Stopwatch()..start();
      final parsed = LrcParser.parseString(source);
      if (parsed.lines.length != count ||
          parsed.tags.length != 5 ||
          parsed.errors.isNotEmpty) {
        throw StateError('Unexpected legacy compatibility result');
      }
      words = terminals = 0;
      for (final line in parsed.lines) {
        checksum += line.timestamp.inMicroseconds + line.text.length;
        for (final word in line.words) {
          checksum += word.timestamp.inMicroseconds + word.text.length;
          if (word.text.isEmpty) {
            terminals++;
          } else {
            words++;
          }
        }
      }
      stopwatch.stop();
      if (run >= 0) durations.add(stopwatch.elapsedMicroseconds / 1000);
    }
    if (enhanced && (words != count * 4 || terminals != count)) {
      throw StateError('Enhanced timing markers were not preserved');
    }
    durations.sort();
    print(jsonEncode({
      'format': enhanced ? 'enhanced' : 'normal',
      'lines': count,
      'bytes': utf8.encode(source).length,
      'runs': repeats,
      'medianMs': (durations[(repeats - 1) ~/ 2] + durations[repeats ~/ 2]) / 2,
      'words': words,
      'terminalMarkers': terminals,
      'checksum': checksum,
    }));
  }
}
