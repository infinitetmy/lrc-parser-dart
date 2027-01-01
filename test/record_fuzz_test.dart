import 'dart:math';
import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';
import '../benchmark/model_signature.dart';

void main() {
  test('seeded malformed and Unicode records preserve exact model', () {
    const fragments = [
      '',
      ' ',
      '\uFEFF',
      '[',
      ']',
      '[ti:',
      '[00:12.2',
      '[00:12.2]',
      '[',
      '[00:60.0]',
      '<0:0.5>',
      '<0:0.5',
      '<0:>',
      '<3',
      '[ti:x]',
      '[offset:-22]',
      '[offset:xx]',
      '[annotation]',
      '[1]',
      '😀',
      '[00:02.50]A',
      '[00:01.0][00:02.0]A',
      '[]',
      'word ',
      ':',
      'x',
      '<',
      '0',
      '>',
      ']]',
    ];
    final rand = Random(5104325);
    const breaks = ['\r', '\r\n', '\n'];
    var local = 0;
    for (var i = 0; i < 512; i++) {
      final src = List.generate(
          1 + rand.nextInt(4),
          (_) =>
              List.generate(1 + rand.nextInt(5),
                  (_) => fragments[rand.nextInt(fragments.length)]).join() +
              breaks[rand.nextInt(breaks.length)]).join();
      for (final f in [LyricsFormat.normal, LyricsFormat.enhanced]) {
        for (final scope in [
          LyricsParseScope.all,
          LyricsParseScope.lyricsOnly
        ]) {
          final a = parseLyrics(src, format: f, scope: scope);
          final b = parseLyrics(src,
              format: f,
              scope: scope,
              strategy: LyricsParseStrategy.recordLocal);
          expect(modelSignature(b), modelSignature(a),
              reason: 'sample $i: $src $f $scope');
          if (b.strategy == LyricsParseStrategy.recordLocal) local++;
        }
      }
    }
    print('record-local $local of 2048');
  });
}
