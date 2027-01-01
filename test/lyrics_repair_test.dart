import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void main() {
  test('closes a complete LRC clock without changing its text', () {
    final result = repairLyrics('[00:12.30Hello');
    expect(result.source, '[00:12.30]Hello');
    expect(result.isValid, isTrue);
    expect(result.changed, isTrue);
    expect(result.changes.single.code, 'missingClosingBracket');
    expect(result.changes.single.line, 1);
    expect(result.changes.single.column, 9);
    expect(result.changes.single.before, '');
    expect(result.changes.single.after, ']');
    expect(result.originalDiagnostics, isNotEmpty);
  });

  test('closes metadata and retains CRLF', () {
    final result = repairLyrics('[ar:Example\r\n[00:01.00]hello\r\n');
    expect(result.source, '[ar:Example]\r\n[00:01.00]hello\r\n');
    expect(result.isValid, isTrue);
  });

  test('splits merged records but leaves collapsed timestamps unchanged', () {
    final result =
        repairLyrics('[00:01.00][00:02.00]a[00:03.00]b\r\n[00:04.00]c\r\n');
    expect(result.source,
        '[00:01.00][00:02.00]a\r\n[00:03.00]b\r\n[00:04.00]c\r\n');
    expect(result.isValid, isTrue);
    expect(result.changes.single.code, 'mergedLine');
  });

  test('closes an enhanced word marker', () {
    final result = repairLyrics('[00:01.00]<00:01.00>A<00:01.50B');
    expect(result.source, '[00:01.00]<00:01.00>A<00:01.50>B');
    expect(result.isValid, isTrue);
  });

  test('rollover is opt-in and applies to line and word clocks', () {
    const source = '[00:65.20]<00:65.20>Example';
    final safe = repairLyrics(source);
    expect(safe.source, source);
    expect(safe.diagnostics, isNotEmpty);
    final result = repairLyrics(source, mode: LyricsRepairMode.bestEffort);
    expect(result.source, '[01:05.20]<01:05.20>Example');
    expect(result.isValid, isTrue);
    expect(result.changes.length, 2);
  });

  test('does not invent an incomplete clock', () {
    const source = '[00:]unknown\n[00:02.00]ok';
    final result = repairLyrics(source, mode: LyricsRepairMode.bestEffort);
    expect(result.source, source);
    expect(result.isValid, isFalse);
  });

  test('repaired source is idempotent; other invalid records remain', () {
    const source = '[ar:Example\n[00:]unknown\n[00:03.00]ok';
    final result = repairLyrics(source);
    expect(result.source, '[ar:Example]\n[00:]unknown\n[00:03.00]ok');
    expect(result.isValid, isFalse);
    final again = repairLyrics(result.source);
    expect(again.source, result.source);
    expect(again.changes, isEmpty);
  });

  test('normal mode preserves literal HTML-like tags', () {
    const source = '[00:01.00]<i>Hello</i> <00:01.00world';
    final result = repairLyrics(source, format: LyricsFormat.normal);
    expect(result.source, source);
    expect(result.changes, isEmpty);
  });

  test('valid source metadata, repeated times and annotation unchanged', () {
    const source = '[ti:Example[2]]\r\n[00:02.00][00:01.00]a [note] <3';
    final result = repairLyrics(source);
    expect(result.source, source);
    expect(result.changes, isEmpty);
    expect(result.isValid, isTrue);
  });

  test('Walaoke and decoded millisecond line brackets', () {
    final w = repairLyrics('[00:01.00F: hi', format: LyricsFormat.walaoke);
    expect(w.source, '[00:01.00]F: hi');
    final q = repairLyrics('[0,200]one(0,200', format: LyricsFormat.qrc);
    expect(q.source, '[0,200]one(0,200)');
    final k = repairLyrics('[0,200]<0,200,0one', format: LyricsFormat.krc);
    expect(k.source, '[0,200]<0,200,0>one');
  });

  test('subtitle payload/style and malformed intervals are not modified', () {
    const srt = '1\n00:00:02,000 --> 00:00:01,000\n<i>Hello</i>\n';
    const vtt =
        'WEBVTT\n\nSTYLE\n::cue { color: red; }\n\n00:01.000 --> 00:02.000\n<v Sam>hi\n';
    const ass =
        '[Events]\nFormat: Start, End, Text\nDialogue: 0:00:01.00,0:00:02.00,{\\i1}Hello\n';
    for (final pair in [
      [LyricsFormat.srt, srt],
      [LyricsFormat.webvtt, vtt],
      [LyricsFormat.ass, ass]
    ]) {
      final result = repairLyrics(pair[1] as String,
          format: pair[0] as LyricsFormat, mode: LyricsRepairMode.bestEffort);
      expect(result.source, pair[1]);
      expect(result.changes, isEmpty);
    }
    expect(repairLyrics(srt, format: LyricsFormat.srt).isValid, isFalse);
  });

  test('uses correct UTF-16 source offsets after an astral character', () {
    const source = '[00:01.00]😀[00:02.00]日本語';
    final result = repairLyrics(source);
    expect(result.source, '[00:01.00]😀\n[00:02.00]日本語');
    expect(result.changes.single.offset, '[00:01.00]😀'.length);
  });

  test('change list replays exactly', () {
    const source = '[ar:Example\r[00:01.00]a[00:02.00]b';
    final result = repairLyrics(source);
    var replay = source;
    for (final change in result.changes) {
      expect(
          replay.substring(change.offset, change.offset + change.before.length),
          change.before);
      replay = replay.replaceRange(
          change.offset, change.offset + change.before.length, change.after);
    }
    expect(replay, result.source);
    expect(result.isValid, isTrue);
  });
}
