import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

Duration at(int milliseconds) => Duration(milliseconds: milliseconds);
List<String> texts(List<LyricsLine> lines) =>
    lines.map((line) => line.text).toList();

void main() {
  test('window clips around the current line and remains immutable', () {
    final timeline = LyricsTimeline.fromSource(
        '[00:01.00]first\n[00:02.00]second\n[00:03.00]third\n[00:04.00]last');
    final cursor = timeline.cursor();
    expect(cursor.window(), isEmpty);
    cursor.update(at(0));
    expect(texts(cursor.window(before: 2, after: 2)), ['first', 'second']);
    expect(cursor.window(before: 0, after: 0), isEmpty);
    cursor.update(at(1000));
    expect(texts(cursor.window(before: 1, after: 1)), ['first', 'second']);
    cursor.update(at(2000));
    final view = cursor.window(before: 1, after: 2);
    expect(texts(view), ['first', 'second', 'third', 'last']);
    expect(view[1], same(cursor.line));
    expect(() => view.clear(), throwsUnsupportedError);
    expect(() => view[0] = view[1], throwsUnsupportedError);
    expect(texts(cursor.window(before: 0, after: 0)), ['second']);
    cursor.update(at(9000));
    expect(texts(cursor.window(before: 1, after: 10)), ['third', 'last']);
    expect(texts(view), ['first', 'second', 'third', 'last']);
    cursor.update(at(1000));
    expect(texts(cursor.window(before: 5, after: 0)), ['first']);
    expect(timeline.cursor().window(), isEmpty);
  });

  test('empty timeline and invalid or very large counts', () {
    final cursor = LyricsTimeline.fromSource('').cursor();
    expect(cursor.window(), isEmpty);
    expect(() => cursor.window(before: -1), throwsRangeError);
    expect(() => cursor.window(after: -1), throwsRangeError);
    cursor.update(Duration.zero);
    expect(cursor.window(before: (1 << 30), after: (1 << 30)), isEmpty);
    final one = LyricsTimeline.fromSource('[00:01.00]one').cursor();
    one.update(at(1000));
    expect(texts(one.window(before: (1 << 30), after: (1 << 30))), ['one']);
  });

  test('chronological occurrences preserve ties, repeats, and source identity',
      () {
    final timeline = LyricsTimeline.fromSource(
        '[00:03.00][00:06.00]repeat\n[00:01.00]early\n[00:03.00]tied\n[00:04.00]next');
    final cursor = timeline.cursor();
    cursor.update(at(3000));
    expect(cursor.line?.text, 'tied');
    final view = cursor.window(before: 2, after: 2);
    expect(texts(view), ['early', 'repeat', 'tied', 'next', 'repeat']);
    expect(view[1], same(view[4]));
    expect(view[2], same(cursor.line));
    cursor.update(at(6000));
    expect(
        texts(cursor.window(before: 2, after: 2)), ['tied', 'next', 'repeat']);
    cursor.update(at(1000));
    expect(texts(cursor.window(before: 1, after: 1)), ['early', 'repeat']);
  });

  test('duration gaps use insertion point and overlaps use active occurrence',
      () {
    const source = '1\n00:00:01,000 --> 00:00:10,000\nA\n\n'
        '2\n00:00:03,000 --> 00:00:05,000\nB\n\n'
        '3\n00:00:03,000 --> 00:00:04,000\nC\n\n'
        '4\n00:00:12,000 --> 00:00:13,000\nD';
    final cursor =
        LyricsTimeline.fromSource(source, format: LyricsFormat.srt).cursor();
    cursor.update(at(0));
    expect(texts(cursor.window(before: 1, after: 2)), ['A', 'B']);
    cursor.update(at(3000));
    expect(cursor.line?.text, 'C');
    expect(texts(cursor.window(before: 1, after: 1)), ['B', 'C', 'D']);
    cursor.update(at(4000));
    expect(cursor.line?.text, 'B');
    expect(texts(cursor.window(before: 1, after: 1)), ['A', 'B', 'C']);
    cursor.update(at(5000));
    expect(cursor.line?.text, 'A');
    expect(texts(cursor.window(before: 1, after: 1)), ['A', 'B']);
    cursor.update(at(10000));
    expect(cursor.line, isNull);
    expect(texts(cursor.window(before: 2, after: 1)), ['B', 'C', 'D']);
    expect(cursor.window(before: 0, after: 0), isEmpty);
    cursor.update(at(12000));
    expect(texts(cursor.window(before: 1, after: 1)), ['C', 'D']);
    cursor.update(at(13000));
    expect(cursor.line, isNull);
    expect(texts(cursor.window(before: 2, after: 1)), ['C', 'D']);
    cursor.update(at(11000));
    expect(texts(cursor.window(before: 1, after: 1)), ['C', 'D']);
    cursor.update(at(3000));
    expect(texts(cursor.window(before: 1, after: 1)), ['B', 'C', 'D']);
  });

  test('window does not change word lookups across ties, repeats and seeks',
      () {
    final timeline = LyricsTimeline.fromSource(
        '[00:01.00][00:05.00]<00:01.1>first<00:01.1>second<00:02.00>\n[00:08.00]last');
    final cursor = timeline.cursor();
    for (final pair in <List<Object?>>[
      [1000, null],
      [1100, 'second'],
      [1999, 'second'],
      [2000, null],
      [5100, 'second'],
      [6000, null],
      [5100, 'second'],
      [1100, 'second'],
      [1000, null],
      [8000, null],
    ]) {
      final stamp = at(pair[0] as int);
      cursor.update(stamp);
      final line = cursor.line;
      final word = cursor.word;
      expect(word?.text, pair[1]);
      expect(word, same(timeline.wordAt(stamp)));
      cursor.window(before: 5, after: 5);
      expect(cursor.line, same(line));
      expect(cursor.word, same(word));
    }
  });

  test('normal repeated timestamps expand to distinct single-stamp lines', () {
    final timeline = LyricsTimeline.fromSource(
        '[00:10.00][00:30.00][00:30.00]Example',
        format: LyricsFormat.normal);
    final cursor = timeline.cursor();
    cursor.update(at(30000));
    final occurrences = cursor.windowOccurrences(before: 2, after: 0);
    expect(occurrences.map((o) => o.start), [at(10000), at(30000), at(30000)]);
    expect(occurrences.map((o) => o.sourceOrder), [0, 1, 2]);
    expect(cursor.occurrence?.sourceOrder, 2);
    expect(timeline.occurrenceAt(at(30000))?.sourceOrder, 2);
    expect(timeline.occurrenceAt(at(0)), isNull);
    for (final occurrence in occurrences) {
      final expanded = occurrence.toLine();
      expect(expanded.text, 'Example');
      expect(expanded.timestamps, [occurrence.timestamp]);
      expect(expanded.timestamps.single.start, occurrence.start);
      expect(expanded.line, occurrence.line.line);
      expect(expanded.column, occurrence.line.column);
      expect(occurrence.duration, isNull);
      expect(occurrence.end, isNull);
      expect(occurrence.line.timestamps.length, 3);
      expect(() => expanded.timestamps.clear(), throwsUnsupportedError);
    }
    expect(() => occurrences.clear(), throwsUnsupportedError);
    expect(occurrences[1].line, same(occurrences[2].line));
  });

  test('enhanced repeated timestamps shift subtimestamps relative to the first',
      () {
    final timeline = LyricsTimeline.fromSource(
        '[00:30.00][00:10.00]<00:30.50>A<00:31.00>B<00:32.00>');
    final cursor = timeline.cursor();
    cursor.update(at(10500));
    final occurrences = cursor.windowOccurrences(before: 0, after: 1);
    expect(occurrences.map((o) => o.start), [at(10000), at(30000)]);
    expect(occurrences.map((o) => o.sourceOrder), [1, 0]);
    expect(cursor.word?.text, 'A');
    final expanded = occurrences.first.toLine();
    expect(expanded.text, 'AB');
    expect(expanded.timestamps.single.start, at(10000));
    expect(expanded.subtimestamps.map((s) => s.start),
        [at(10500), at(11000), at(12000)]);
    expect(expanded.subtimestamps.map((s) => s.raw),
        ['<00:30.50>', '<00:31.00>', '<00:32.00>']);
    expect(expanded.segments.last.text, isEmpty);
    expect(occurrences.first.line.subtimestamps.map((s) => s.start),
        [at(30500), at(31000), at(32000)]);
    expect(occurrences.last.toLine().subtimestamps.map((s) => s.start),
        [at(30500), at(31000), at(32000)]);
    expect(cursor.update(at(12000))?.text, 'AB');
    expect(cursor.word, isNull);
    expect(cursor.update(at(31000))?.text, 'AB');
    expect(cursor.word?.text, 'B');
  });

  test('occurrence windows retain subtitle duration, metadata and gap behavior',
      () {
    const source = 'identifier\nnot timing\n';
    final empty =
        LyricsTimeline.fromSource(source, format: LyricsFormat.srt).cursor();
    expect(empty.windowOccurrences(), isEmpty);
    final timeline = LyricsTimeline.fromSource(
        'WEBVTT\n\na\n00:01.000 --> 00:02.000 align:start\nA\n\n'
        'b\n00:03.000 --> 00:04.000\nB',
        format: LyricsFormat.webvtt);
    final cursor = timeline.cursor();
    expect(cursor.windowOccurrences(), isEmpty);
    expect(() => cursor.windowOccurrences(before: -1), throwsRangeError);
    cursor.update(at(1500));
    final a = cursor.occurrence!;
    expect(a.start, at(1000));
    expect(a.duration, at(1000));
    expect(a.end, at(2000));
    expect(a.toLine(), same(a.line));
    expect(a.toLine().attributes, a.line.attributes);
    cursor.update(at(2500));
    expect(cursor.occurrence, isNull);
    final gap = cursor.windowOccurrences(before: 1, after: 1);
    expect(gap.map((o) => o.start), [at(1000), at(3000)]);
    expect(gap.map((o) => o.end), [at(2000), at(4000)]);
  });

  test('small windows on a large timeline support distant seeks', () {
    final source = List.generate(20000, (i) {
      final seconds = (i ~/ 1000).toString().padLeft(2, '0');
      final millis = (i % 1000).toString().padLeft(3, '0');
      return '[00:$seconds.$millis]$i';
    }).join('\n');
    final timeline = LyricsTimeline.fromSource(source);
    expect(timeline.length, 20000);
    final cursor = timeline.cursor();
    for (final i in [10000, 19000, 500, 17000, 15]) {
      cursor.update(at(i));
      expect(texts(cursor.window()),
          List.generate(11, (j) => (i - 5 + j).toString()));
      expect(cursor.line, same(timeline.at(at(i))));
    }
  });
}
