import 'dart:convert';
import 'dart:io';

import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void exact(RawLyricsDocument doc, String source) {
  expect(doc.toSource(), source);
  expect(doc.records.map((record) => record.raw).join(), source);
  var offset = 0;
  for (final record in doc.records) {
    expect(record.startOffset, offset);
    expect(source.substring(record.startOffset, record.endOffset), record.raw);
    expect(source.substring(record.startOffset, record.contentEndOffset),
        record.body);
    offset = record.endOffset;
  }
  expect(offset, source.length);
}

Matcher editError(RawLyricsEditError code) =>
    throwsA(isA<RawLyricsEditException>().having((e) => e.code, 'code', code));

void main() {
  test('SRT preserves BOM, CRLF, mixed records and literal HTML', () {
    const source = '\uFEFF1\r\n00:00:01,000 --> 00:00:02,000 X1:12\r\n'
        '<i>試験🎧 &amp; text</i>\r\nplain line\r\n\r\n'
        '2\r00:00:03,000 --> 00:00:04,000\r123';
    final raw = readRawLyrics(source, format: LyricsFormat.srt);
    exact(raw, source);
    expect(raw.hasBom, isTrue);
    expect(raw.normalizedAvailable, isTrue);
    expect(raw.diagnostics, isEmpty);
    expect(raw.records[0].kinds, {RawLyricsRecordKind.cueIdentifier});
    expect(raw.records[1].kinds, {RawLyricsRecordKind.cueTiming});
    expect(raw.records[2].kinds, {RawLyricsRecordKind.cueText});
    expect(raw.records[2].modelText, '<i>試験🎧 &amp; text</i>\nplain line');
    expect(raw.records[2].hasInlineControls, isTrue);
    expect(raw.records[2].plainText, isNull);
    expect(raw.records[3].plainText, 'plain line');
    expect(raw.records[5].lineEnding, '\r');
    expect(raw.records.last.body, '123');
    expect(raw.records.last.lineEnding, '');
    expect(raw.records[0].cue?.attributes['cue.settings'], 'X1:12');
    expect(() => raw.replacePlainText(3, 'replacement'),
        editError(RawLyricsEditError.unsafePlainText));
    expect(() => raw.replacePlainText(4, '<b>replacement</b>'),
        editError(RawLyricsEditError.invalidReplacement));
    final changed = raw.replacePlainText(4, 'edited 🖊');
    exact(changed, source.replaceFirst('plain line', 'edited 🖊'));
    exact(raw, source);
    expect(changed.records[2].modelText, '<i>試験🎧 &amp; text</i>\nedited 🖊');
  });

  test('WebVTT preserves header, STYLE/NOTE/REGION content and settings', () {
    const source = 'WEBVTT title\nKind: captions\n\nNOTE heading\ncomment\n\n'
        'STYLE\n::cue {color:red}\n\nREGION\nid:r\n\nidentifier\n'
        '00:01.000 --> 00:02.000 region:r align:start\n'
        '<v A><b>語</b> <00:01.500>word\n';
    final doc = readRawLyrics(source, format: LyricsFormat.webvtt);
    exact(doc, source);
    expect(doc.diagnostics, isEmpty);
    for (final line in [1, 2]) {
      expect(doc.records[line - 1].kinds, {RawLyricsRecordKind.header});
    }
    for (final line in [4, 5]) {
      expect(doc.records[line - 1].kinds, {RawLyricsRecordKind.comment});
    }
    for (final line in [7, 8]) {
      expect(doc.records[line - 1].kinds, {RawLyricsRecordKind.style});
    }
    for (final line in [10, 11]) {
      expect(doc.records[line - 1].kinds, {RawLyricsRecordKind.region});
    }
    expect(doc.records[12].kinds, {RawLyricsRecordKind.cueIdentifier});
    expect(doc.records[13].kinds, {RawLyricsRecordKind.cueTiming});
    expect(doc.records[14].kinds, {RawLyricsRecordKind.cueText});
    expect(doc.records[14].modelText, '<v A><b>語</b> <00:01.500>word');
    expect(doc.records[14].plainText, isNull);
    expect(doc.records[12].cue?.attributes['cue.identifier'], 'identifier');
    expect(doc.records[14].cue?.attributes['cue.settings'],
        'region:r align:start');
    final edited = doc.replaceRecord(8, '::cue {font-weight:bold}');
    exact(edited,
        source.replaceFirst('::cue {color:red}', '::cue {font-weight:bold}'));
    exact(doc, source);
  });

  test('ASS/SSA keeps style, comments, fields, controls and comma text', () {
    const source = '[Script Info]\nTitle: synthetic\n; comment\n'
        '[V4+ Styles]\nFormat: Name, Fontname\nStyle: Default,Arial\n'
        '[Events]\nFormat: Start, End, Text\n'
        'Dialogue: 0:00:01.00,0:00:03.00,{\\k30}word,comma\\Nline\n'
        'Comment: 0:00:01.00,0:00:03.00,hidden\n'
        'Dialogue: 0:00:04.00,0:00:05.00,plain, comma\n'
        'unknown physical record';
    final doc = readRawLyrics(source, format: LyricsFormat.ass);
    exact(doc, source);
    expect(doc.diagnostics, isEmpty);
    expect(doc.records[0].kinds, {RawLyricsRecordKind.section});
    expect(doc.records[1].kinds, {RawLyricsRecordKind.header});
    expect(doc.records[2].kinds, {RawLyricsRecordKind.comment});
    expect(doc.records[4].kinds, {RawLyricsRecordKind.formatDeclaration});
    expect(doc.records[5].kinds, {RawLyricsRecordKind.style});
    expect(doc.records[8].kinds, {RawLyricsRecordKind.dialogue});
    expect(doc.records[8].modelText, '{\\k30}word,comma\\Nline');
    expect(doc.records[8].hasInlineControls, isTrue);
    expect(doc.records[8].plainText, isNull);
    expect(doc.records[9].kinds, {RawLyricsRecordKind.comment});
    expect(doc.records[10].plainText, 'plain, comma');
    expect(doc.records[11].kinds, {RawLyricsRecordKind.unknown});
    final styleEdited = doc.replaceRecord(6, 'Style: Default,Courier');
    exact(styleEdited,
        source.replaceFirst('Style: Default,Arial', 'Style: Default,Courier'));
    final edited = doc.replacePlainText(11, 'other, text');
    exact(edited, source.replaceFirst('plain, comma', 'other, text'));
  });

  test('LRC, enhanced, Walaoke, decoded QRC and KRC raw round trips', () {
    final samples = <LyricsFormat, String>{
      LyricsFormat.normal: '\uFEFF[ti:Title]\r\n[00:01.00][00:02.00]hello',
      LyricsFormat.enhanced: '[00:01.00]<00:01.000>語<00:02.000>test',
      LyricsFormat.walaoke: '[00:01.00]F: hello\n[00:02.00]D: duet',
      LyricsFormat.qrc:
          '<QrcInfos><LyricInfo><Lyric_1 LyricContent="[ti:Title]\n'
              '[1000,500]word(1000,500)"/></LyricInfo></QrcInfos>',
      LyricsFormat.krc:
          '[language:e30=]\r\n[1000,500]start <0,200,0>A <200,300,1>B',
    };
    for (final sample in samples.entries) {
      final doc = readRawLyrics(sample.value, format: sample.key);
      exact(doc, sample.value);
      expect(doc.normalizedAvailable, isTrue);
      expect(
          doc.records.any((r) => r.kinds.contains(RawLyricsRecordKind.lyric)),
          isTrue,
          reason: sample.key.toString());
      if (sample.key == LyricsFormat.normal) {
        expect(doc.records.last.plainText, 'hello');
        final edited = doc.replacePlainText(2, 'changed');
        exact(edited, sample.value.replaceFirst('hello', 'changed'));
      } else if (sample.key == LyricsFormat.enhanced ||
          sample.key == LyricsFormat.qrc ||
          sample.key == LyricsFormat.krc) {
        expect(doc.records.last.plainText, isNull);
      }
      if (sample.key == LyricsFormat.qrc) {
        expect(doc.records.first.kinds.contains(RawLyricsRecordKind.envelope),
            isTrue);
      }
    }
  });

  test('empty, malformed and unknown source retained exactly; explicit edits',
      () {
    final empty = readRawLyrics('', format: LyricsFormat.normal);
    exact(empty, '');
    expect(empty.records, isEmpty);
    const source = '[ti:broken\r\nunrecognized 🎧\n[00:01.00]text\r';
    final doc = readRawLyrics(source, format: LyricsFormat.normal);
    exact(doc, source);
    expect(doc.diagnostics, isNotEmpty);
    expect(() => doc.replacePlainText(3, 'unsafe'),
        editError(RawLyricsEditError.unsafePlainText));
    expect(() => doc.replaceRecord(0, 'x'),
        editError(RawLyricsEditError.invalidLine));
    expect(() => doc.replaceRecord(1, 'a\nb'),
        editError(RawLyricsEditError.invalidReplacement));
    final changed = doc.replaceRecord(1, '[ti:fixed]');
    exact(changed, '[ti:fixed]\r\nunrecognized 🎧\n[00:01.00]text\r');
    expect(() => doc.records.clear(), throwsUnsupportedError);
    expect(() => doc.records[0].kinds.clear(), throwsUnsupportedError);
    expect(() => doc.records[0].entries.clear(), throwsUnsupportedError);
  });

  test('all shared grammar fixtures retain exact raw records', () {
    final fixtureFile = File('grammar/test/subtitle_cases.json');
    if (!fixtureFile.existsSync()) return;
    final fixtures = jsonDecode(fixtureFile.readAsStringSync()) as List;
    for (final item in fixtures.cast<Map<String, dynamic>>()) {
      final format = LyricsFormat.values
          .firstWhere((f) => f.toString() == 'LyricsFormat.' + item['format']);
      final source = item['source'] as String;
      final raw = readRawLyrics(source, format: format);
      expect(raw.format, format, reason: item['name']);
      exact(raw, source);
    }
  });
}
