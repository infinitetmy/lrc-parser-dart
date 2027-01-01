import 'dart:convert';
import 'dart:io';

import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void check(String name, Object? actual, Object? expected) {
  expect(actual, expected, reason: name);
}

void checkFormats() {
  const cases = <String, LyricsFormat?>{
    '[00:01.00]plain': LyricsFormat.normal,
    '\uFEFF[ar:Test]\r\n[00:00.10][00:01.00]': LyricsFormat.normal,
    '[ti:F: <00:01.00>]\n[00:01.00]text M: <3 <44>': LyricsFormat.normal,
    '[00:01.00]one\n[00:02.00]two <00:02.50>three': LyricsFormat.enhanced,
    '[00:01.00]F: <00:01.00>word': LyricsFormat.enhanced,
    '[ti:broken\n[00:01.00]<66:66.77>word': LyricsFormat.enhanced,
    '[00:01.00]F: One': LyricsFormat.walaoke,
    '[00:01.00]plain\r[00:02.00] M:Two': LyricsFormat.walaoke,
    '[00:01.00][00:02.00]D: Three': LyricsFormat.walaoke,
    '[ar:Test]\n[1000,200]word(1000,200)': LyricsFormat.qrc,
    '[language:e30=]\n[1000,200]<0,200,0>word': LyricsFormat.krc,
    '<QrcInfos><LyricInfo><Lyric_1 LyricContent="[0,200]text"/>'
        '</LyricInfo></QrcInfos>': LyricsFormat.qrc,
    '': null,
    'untimed words <00:00.00>': null,
    '[ti:Title]\n[ar:Artist]': null,
    '[00:01.00broken': null,
    '[ti:(0,200) <0,200,0>]\n[0,200]plain': null,
    '[0,200]<0,200,0>word(0,200)': null,
  };
  cases.forEach((source, expected) {
    final actual = detectLyricsFormat(source);
    if (actual != expected) {
      throw StateError('Expected $expected, got $actual for $source');
    }
  });
}

void checkTraversal() {
  final normal = parseLyrics(
      '[ti:First]\n[00:01.2][01:02.345] A<00:04.00>\n[ti:]\n[01:04.00]',
      format: LyricsFormat.normal);
  check(
      'entry order', normal.entries.map((e) => e.line).toList(), [1, 2, 3, 4]);
  check('duplicate keys and empty values',
      normal.metadata.map((e) => [e.key, e.value]).toList(), [
    ['ti', 'First'],
    ['ti', '']
  ]);
  check('normal text and empty lines', normal.lines.map((l) => l.text).toList(),
      [' A<00:04.00>', '']);
  check(
      'repeated line times',
      normal.lines.first.timestamps
          .map((t) => t.start?.inMilliseconds)
          .toList(),
      [1200, 62345]);
  check('normal mode has no subtimestamps', normal.subtimestamps.length, 0);

  final enhanced = parseLyrics(
      '[00:01.00][00:09.00]first <00:01.1234567>second<00:02.00><00:03.00>');
  final line = enhanced.lines.single;
  check('enhanced line times', line.timestamps.length, 2);
  check(
      'untimed prefix, adjacent and terminal word timestamps',
      line.segments
          .map((s) => [s.text, s.timestamp?.start?.inMicroseconds])
          .toList(),
      [
        ['first ', null],
        ['second', 1123456],
        ['', 2000000],
        ['', 3000000]
      ]);
  check('keep original precision', line.subtimestamps.first.raw,
      '<00:01.1234567>');

  final duet = parseLyrics('[00:00.00]F: One\n[00:01.00]Two',
      format: LyricsFormat.walaoke);
  check('singer prefixes separate from text',
      duet.lines.map((l) => [l.singer, l.text]).toList(), [
    ['F:', ' One'],
    [null, 'Two']
  ]);

  final qrc = parseLyrics('[offset:-20]\n[1000,500]A (1000,200)B(1200,300) end',
      format: LyricsFormat.qrc);
  final krc = parseLyrics(
      '[offset:-20]\n[1000,500]start <0,200,0>A <200,300,1>B',
      format: LyricsFormat.krc);
  for (final result in [qrc, krc]) {
    check('offset preserved as metadata', result.metadata.single.value, '-20');
    check('line duration', result.timestamps.single.duration?.inMilliseconds,
        500);
    check(
        'absolute word times and durations',
        result.subtimestamps
            .map((t) => [t.start?.inMilliseconds, t.duration?.inMilliseconds])
            .toList(),
        [
          [1000, 200],
          [1200, 300]
        ]);
    check(
        'timing associated with correct word',
        result.lines.single.segments
            .where((s) => s.timestamp != null)
            .map((s) => s.text)
            .toList(),
        ['A ', 'B']);
  }
  check('QRC untimed suffix', qrc.lines.single.text, 'A B end');
  check('KRC untimed prefix', krc.lines.single.text, 'start A B');
  check('KRC raw offset', krc.subtimestamps.last.offset?.inMilliseconds, 200);
  check('KRC flag', krc.subtimestamps.last.flag, 1);

  final recovered = parseLyrics('[00:00.00]A[00:02.00]<66:66.77>B');
  check('merged entries keep their location',
      recovered.lines.map((l) => [l.line, l.column, l.text]).toList(), [
    [1, 0, 'A'],
    [1, 11, 'B']
  ]);
  final bad = recovered.subtimestamps.single;
  check('invalid timestamp is still traversable',
      [bad.raw, bad.start, bad.line, bad.column], ['<66:66.77>', null, 1, 21]);
}

void main() {
  test('legacy shortcuts handle single-digit minutes', () {
    const source = '[ti:Title]\n[1:02.30]word';
    expect(LrcParser.parseTagsOnly(source), {'ti': 'Title'});
    expect(LrcParser.parseLyricsOnly(source).single.text, 'word');
  });
  test('detect formats and ambiguous inputs', checkFormats);
  test('traverse metadata, lines and segments across formats', checkTraversal);
  test('diagnostic positions and numeric validation', checkDiagnostics);
  final fixtures = File('grammar/test/cases.json');
  if (!fixtures.existsSync()) {
    test('shared grammar cases', () {},
        skip: 'Run git submodule update --init -- grammar');
    return;
  }
  final cases = jsonDecode(fixtures.readAsStringSync()) as List;
  for (final sample in cases) {
    test(sample['name'], () {
      final name = sample['name'];
      final format = sample['format'];
      final result = parseLyrics(sample['source'],
          format: format == null
              ? null
              : LyricsFormat.values
                  .firstWhere((f) => f.toString() == 'LyricsFormat.$format'));
      check(name, result.diagnostics.map((d) => d.code).toList(),
          sample['issues'] ?? []);
      check(
          '$name (line timestamps)',
          result.timestamps.map((t) => t.raw).toList(),
          result.contexts('timeTag').map((n) => n.text).toList());
      check('$name (metadata)', result.metadata.length,
          result.contexts('idLine').length);
      final rules = sample['rules'] as Map? ?? {};
      for (final rule in rules.keys) {
        check('$name ($rule)',
            result.contexts(rule).map((n) => n.text).toList(), rules[rule]);
      }
    });
  }
}

void checkDiagnostics() {
  final problems =
      detectAbnormalities('[ar:name\r[00:01.00]A[00:02.00]B\r\n[00:]');
  check('line and column', problems.map((d) => [d.line, d.column]).toList(), [
    [1, 0],
    [2, 11],
    [3, 0]
  ]);
  const values = '[offset:0:33]\n[00:60.00]a<66:66.77>b[00:01.00]c';
  final issues = detectAbnormalities(values);
  check('invalid fields survive line recovery',
      issues.map((d) => [d.code, d.line, d.column]).toList(), [
    ['invalidOffset', 1, 8],
    ['invalidSeconds', 2, 4],
    ['invalidSeconds', 2, 15],
    ['mergedLine', 2, 22],
  ]);
  check(
      'normal mode skips word validation',
      detectAbnormalities(values, format: LyricsFormat.normal)
          .map((d) => d.code)
          .toList(),
      ['invalidOffset', 'invalidSeconds', 'mergedLine']);
  check(
      'signed offsets, long minutes and seconds boundary',
      detectAbnormalities('[offset:+100]\n[offset:-50]\n[100:59.00]<1:2.3>ok'),
      []);
}
