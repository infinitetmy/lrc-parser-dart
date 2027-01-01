import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

Duration at(int seconds, [int micros = 0]) =>
    Duration(seconds: seconds, microseconds: micros);

void main() {
  const srt = '1\n00:00:01,000 --> 00:00:10,000\nA\n\n'
      '2\n00:00:03,000 --> 00:00:05,000\nB\n\n'
      '3\n00:00:03,000 --> 00:00:04,000\nC\n\n'
      '4\n00:00:12,000 --> 00:00:13,000\nD';
  test('half-open bounds, overlaps, gaps and seeking', () {
    final timeline = LyricsTimeline.fromSource(srt, format: LyricsFormat.srt);
    expect(timeline.length, 4);
    final positions = [
      at(0),
      at(1),
      at(3, -1),
      at(3),
      at(4),
      at(5),
      at(10, -1),
      at(10),
      at(12),
      at(13),
      at(999),
    ];
    final wanted = [null, 'A', 'A', 'C', 'B', 'A', 'A', null, 'D', null, null];
    expect(positions.map((t) => timeline.at(t)?.text), wanted);
    final cursor = timeline.cursor();
    expect(positions.map((t) => cursor.update(t)?.text), wanted);
    expect(
        positions.reversed.map((t) => cursor.update(t)?.text), wanted.reversed);
    expect(cursor.word, isNull);
    expect(timeline.wordAt(at(3)), isNull);
  });
  test('explicit duration awareness is optional for legacy timelines', () {
    final lines = parseLyrics(srt, format: LyricsFormat.srt).lines;
    expect(LyricsTimeline.fromLines(lines).at(at(5))?.text, 'C');
    final aware = LyricsTimeline.fromLines(lines, respectDurations: true);
    expect(aware.at(at(5))?.text, 'A');
    expect(aware.at(at(999)), isNull);
    expect(
        LyricsTimeline.fromSource(srt,
                format: LyricsFormat.srt, respectDurations: false)
            .at(at(999))
            ?.text,
        'D');
    final lrc = LyricsTimeline.fromSource('[00:01.00]first\n[00:03.00]last',
        format: LyricsFormat.normal);
    expect(lrc.at(at(100))?.text, 'last');
  });
  test('VTT also respects its explicit end by default', () {
    final timeline = LyricsTimeline.fromSource(
        'WEBVTT\n\n00:01.000 --> 00:02.000\nhello',
        format: LyricsFormat.webvtt);
    expect(timeline.at(at(1))?.text, 'hello');
    expect(timeline.at(at(2)), isNull);
  });
}
