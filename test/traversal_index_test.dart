import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void main() {
  const source = '\uFEFF[ti:Demo]\r  [0:01.2][0:11.2]one 🎧<0:01.9>two<0:02.0>'
      '\r\n[0:00.6]early\n[0:03.0]first\n[0:03.0]last\n[0:99.0]bad';
  test('scanner preserves physical positions, text and all timings', () {
    for (final format in [LyricsFormat.normal, LyricsFormat.enhanced]) {
      final scanned = LyricsScanner(source, format: format).lines.toList();
      final parsed = parseLyrics(source, format: format).lines.toList();
      List<Object?> signature(LyricsLine l) => [
            l.line,
            l.column,
            l.text,
            for (final t in [...l.timestamps, ...l.subtimestamps])
              [t.raw, t.start, t.line, t.column]
          ];
      expect(scanned.map(signature), parsed.map(signature));
    }
    expect(() => LyricsScanner(source, format: LyricsFormat.krc),
        throwsArgumentError);
  });
  test('time boundaries, ties, repeats, backward seeks and terminal clocks',
      () {
    final timeline = LyricsTimeline.fromSource(source);
    final cursor = timeline.cursor();
    expect(timeline.length, 5);
    for (final pair in <List<Object?>>[
      [100, null, null],
      [600, 'early', null],
      [1200, 'one 🎧two', null],
      [1900, 'one 🎧two', 'two'],
      [2000, 'one 🎧two', null],
      [3000, 'last', null],
      [11900, 'one 🎧two', 'two'],
      [12000, 'one 🎧two', null],
      [11999, 'one 🎧two', 'two'],
      [1800, 'one 🎧two', null],
      [0, null, null],
    ]) {
      final at = Duration(milliseconds: pair[0] as int);
      expect(cursor.update(at)?.text, pair[1]);
      expect(cursor.word?.text, pair[2]);
      expect(cursor.line, same(timeline.at(at)));
      expect(cursor.word, same(timeline.wordAt(at)));
    }
  });
  test('forward jumps and independent cursors agree with indexed seeks', () {
    final src =
        List.generate(120, (i) => '[00:00.${i.toString().padLeft(3, "0")}]$i')
            .join('\n');
    final t = LyricsTimeline.fromSource(src), a = t.cursor(), b = t.cursor();
    for (final i in [0, 7, 8, 9, 64, 119, 3, 1000, -1]) {
      final at = Duration(milliseconds: i);
      expect(a.update(at), same(t.at(at)));
    }
    expect(b.line, isNull);
    expect(
        LyricsTimeline.fromSource('').cursor().update(Duration.zero), isNull);
  });
}
