import 'dart:math';

import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

Duration ms(int value) => Duration(milliseconds: value);

void main() {
  group('opt-in offsets', () {
    const source = '[offset:+250]\n'
        '[00:01.00][00:03.00]<00:01.00>A<00:01.50>B<00:01.90>\n'
        '[00:05.00]end\n[offset:invalid]';

    test('positive metadata offset advances lookup without changing clocks',
        () {
      final original = LyricsTimeline.fromSource(source);
      final shifted =
          LyricsTimeline.fromSource(source, applyMetadataOffset: true);
      expect(original.offset, Duration.zero);
      expect(shifted.offset, ms(250));
      expect(original.at(ms(749)), isNull);
      expect(shifted.at(ms(749)), isNull);
      expect(original.at(ms(750)), isNull);
      final first = shifted.occurrenceAt(ms(750))!;
      expect(first.start, ms(1000));
      expect(first.timestamp.raw, '[00:01.00]');
      expect(shifted.wordAt(ms(750))?.text, 'A');
      expect(shifted.wordAt(ms(1250))?.text, 'B');
      expect(shifted.wordAt(ms(1650)), isNull);
      final repeated = shifted.occurrenceAt(ms(2750))!;
      expect(repeated.start, ms(3000));
      expect(repeated.toLine().segments.first.timestamp!.start, ms(3000));
      expect(shifted.wordAt(ms(3250))?.text, 'B');
      expect(shifted.wordAt(ms(3650)), isNull);
      final cursor = shifted.cursor();
      expect(cursor.activeOccurrences, isEmpty);
      cursor.update(ms(3250));
      expect(cursor.word?.text, 'B');
      expect(cursor.occurrence?.start, ms(3000));
      expect(cursor.activeOccurrences.single.start, ms(3000));
      cursor.update(ms(750));
      expect(cursor.word?.text, 'A');
      cursor.update(ms(749));
      expect(cursor.line, isNull);
      expect(cursor.activeOccurrences, isEmpty);
    });

    test('explicit overrides, negative offsets, zero starts, negative seek',
        () {
      final delayed = LyricsTimeline.fromSource(source,
          applyMetadataOffset: true, offset: ms(-500));
      expect(delayed.offset, ms(-500));
      expect(delayed.occurrenceAt(ms(1499)), isNull);
      expect(delayed.occurrenceAt(ms(1500))!.start, ms(1000));
      expect(delayed.wordAt(ms(2000))?.text, 'B');
      final zero = LyricsTimeline.fromSource(source,
          applyMetadataOffset: true, offset: Duration.zero);
      expect(zero.occurrenceAt(ms(999)), isNull);
      final early =
          LyricsTimeline.fromSource('[00:00.00]start', offset: ms(100));
      expect(early.at(ms(-101)), isNull);
      expect(early.at(ms(-100))?.text, 'start');
      expect(early.cursor().update(ms(-100))?.text, 'start');
      final duplicate = LyricsTimeline.fromSource(
          '[offset:10]\n[00:01.00]x\n[OFFSET:-20]\n[offset:abc]\n'
          '[offset:9007199254741]',
          applyMetadataOffset: true);
      expect(duplicate.offset, ms(-20));
      expect(duplicate.at(ms(1019)), isNull);
      expect(duplicate.at(ms(1020))?.text, 'x');
    });

    test('fromLines explicit offset also shifts duration-aware intervals', () {
      final timeline = LyricsTimeline.fromLines(
          [LyricsLine.cue(start: ms(1000), duration: ms(1000), text: 'A')],
          respectDurations: true, offset: ms(250));
      expect(timeline.at(ms(749)), isNull);
      expect(timeline.at(ms(750))?.text, 'A');
      expect(timeline.at(ms(1749))?.text, 'A');
      expect(timeline.at(ms(1750)), isNull);
      expect(timeline.activeLinesAt(ms(1750)), isEmpty);
      final cursor = timeline.cursor();
      cursor.update(ms(750));
      expect(cursor.activeOccurrences.single.start, ms(1000));
      cursor.update(ms(1750));
      expect(cursor.occurrence, isNull);
      expect(cursor.activeOccurrences, isEmpty);
    });
  });

  group('simultaneous active occurrences', () {
    test('repeat and translation at equal times remain distinct', () {
      final timeline = LyricsTimeline.fromSource(
          '[00:02.00]late\n'
          '[00:01.00][00:01.00][00:03.00]first\n'
          '[00:01.00]translation\n'
          '[00:03.00]translation repeat',
          format: LyricsFormat.normal);
      expect(timeline.activeOccurrencesAt(ms(999)), isEmpty);
      final one = timeline.activeOccurrencesAt(ms(1000));
      expect(one.map((x) => x.line.text), ['first', 'first', 'translation']);
      expect(one.map((x) => x.sourceOrder), [1, 2, 4]);
      expect(timeline.at(ms(1000))?.text, 'translation');
      expect(() => one.clear(), throwsUnsupportedError);
      expect(timeline.activeLinesAt(ms(2000)).map((x) => x.text), ['late']);
      expect(timeline.activeLinesAt(ms(3000)).map((x) => x.text),
          ['first', 'translation repeat']);
      final cursor = timeline.cursor();
      cursor.update(ms(3000));
      expect(
          cursor.activeOccurrences.map((x) => x.start), [ms(3000), ms(3000)]);
      cursor.update(ms(1000));
      expect(cursor.activeOccurrences.map((x) => x.sourceOrder), [1, 2, 4]);
      expect(cursor.line?.text, 'translation');
    });

    test('interval query matches a direct scan across seeded overlaps', () {
      final random = Random(9201);
      final lines = List.generate(
          200,
          (i) => LyricsLine.cue(
              start: ms(random.nextInt(30) * 100),
              duration: ms((1 + random.nextInt(25)) * 100),
              text: 'cue $i'));
      final timeline = LyricsTimeline.fromLines(lines,
          respectDurations: true, offset: ms(-75));
      final cursor = timeline.cursor();
      for (var i = 0; i < 300; i++) {
        final position = ms(random.nextInt(6000) - 200);
        final adjusted = position - ms(75);
        final expected = List.generate(lines.length, (i) => i)
            .where((i) =>
                lines[i].timestamps.single.start! <= adjusted &&
                adjusted < lines[i].timestamps.single.end!)
            .toList()
          ..sort((a, b) {
            final byTime = lines[a]
                .timestamps
                .single
                .start!
                .compareTo(lines[b].timestamps.single.start!);
            return byTime != 0 ? byTime : a.compareTo(b);
          });
        expect(timeline.activeOccurrencesAt(position).map((x) => x.sourceOrder),
            expected);
        expect(timeline.occurrenceAt(position)?.sourceOrder,
            expected.isEmpty ? null : expected.last);
        cursor.update(position);
        expect(cursor.activeOccurrences.map((x) => x.sourceOrder), expected);
      }
    });

    test('subtitle overlaps use half-open intervals and keep single selection',
        () {
      final timeline = LyricsTimeline.fromSource(
          '1\n00:00:01,000 --> 00:00:05,000\nouter\n\n'
          '2\n00:00:02,000 --> 00:00:03,000\ninner\n\n'
          '3\n00:00:02,000 --> 00:00:06,000\ntranslation\n\n'
          '4\n00:00:07,000 --> 00:00:08,000\nlast\n',
          format: LyricsFormat.srt);
      List<String> active(int time) =>
          timeline.activeLinesAt(ms(time)).map((x) => x.text).toList();
      expect(active(999), []);
      expect(active(1000), ['outer']);
      expect(active(2000), ['outer', 'inner', 'translation']);
      expect(timeline.at(ms(2000))?.text, 'translation');
      expect(active(3000), ['outer', 'translation']);
      expect(active(5000), ['translation']);
      expect(active(6000), []);
      expect(active(7000), ['last']);
      expect(active(8000), []);
      final cursor = timeline.cursor();
      cursor.update(ms(2000));
      expect(cursor.activeOccurrences.map((x) => x.line.text),
          ['outer', 'inner', 'translation']);
      cursor.update(ms(6000));
      expect(cursor.activeOccurrences, isEmpty);
      cursor.update(ms(2000));
      expect(cursor.activeOccurrences.length, 3);
    });
  });

  group('Walaoke singer inheritance', () {
    const source = '[00:01.00]initial\n'
        '[00:02.00]F:explicit\n'
        '[00:03.00][00:09.00]inherited\n'
        '[00:04.00]D:duet\n'
        '[00:05.00]next\n'
        '[00:06.00]M:male\n'
        '[00:07.00]last\n';
    test('effective singer follows source order and repeats, without mutation',
        () {
      final timeline =
          LyricsTimeline.fromSource(source, format: LyricsFormat.walaoke);
      final initial = timeline.occurrenceAt(ms(1000))!;
      expect(initial.effectiveSinger, 'M:');
      expect(initial.line.singer, isNull);
      expect(timeline.effectiveSingerAt(ms(2000)), 'F:');
      expect(timeline.occurrenceAt(ms(3000))!.line.singer, isNull);
      expect(timeline.effectiveSingerAt(ms(3000)), 'F:');
      expect(timeline.effectiveSingerAt(ms(4000)), 'D:');
      expect(timeline.effectiveSingerAt(ms(5000)), 'D:');
      expect(timeline.effectiveSingerAt(ms(7000)), 'M:');
      final repeated = timeline.occurrenceAt(ms(9000))!;
      expect(repeated.effectiveSinger, 'F:');
      expect(repeated.line.singer, isNull);
      expect(repeated.toLine().singer, isNull);
      final cursor = timeline.cursor();
      cursor.update(ms(9000));
      expect(cursor.effectiveSinger, 'F:');
      cursor.update(ms(5000));
      expect(cursor.effectiveSinger, 'D:');
      cursor.update(ms(999));
      expect(cursor.effectiveSinger, isNull);
    });
    test('inheritance can be disabled and enabled for pre-parsed lines', () {
      final lines = parseLyrics(source, format: LyricsFormat.walaoke).lines;
      final noInheritance = LyricsTimeline.fromSource(source,
          format: LyricsFormat.walaoke, inheritWalaokeSinger: false);
      expect(noInheritance.effectiveSingerAt(ms(3000)), isNull);
      expect(noInheritance.effectiveSingerAt(ms(2000)), 'F:');
      final indexed =
          LyricsTimeline.fromLines(lines, inheritWalaokeSinger: true);
      expect(indexed.effectiveSingerAt(ms(3000)), 'F:');
      expect(indexed.effectiveSingerAt(ms(9000)), 'F:');
      expect(
          LyricsTimeline.fromLines(lines).effectiveSingerAt(ms(3000)), isNull);
    });
  });
}
