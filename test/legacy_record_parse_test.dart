import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:antlr4/antlr4.dart';
import 'package:lrc_parser/lrc_parser.dart';
import 'package:lrc_parser/src/generated/LRCMixedLexer.dart';
import 'package:lrc_parser/src/generated/LRCMixedParser.dart';
import 'package:lrc_parser/src/legacy_record_parse.dart';
import 'package:lrc_parser/src/lrc_error_listener.dart';
import 'package:lrc_parser/src/lrc_handler.dart';
import 'package:lrc_parser/src/model/lyrics_model.dart';
import 'package:test/test.dart';

// The original complete-document path is the reference for compatibility.
// Both paths deliberately use the same legacy semantic visitor.
LrcFile document(String input) {
  final errors = LrcErrorListener();
  final lexer = LRCMixedLexer(InputStream.fromString(input));
  lexer.removeErrorListeners();
  lexer.addErrorListener(errors);
  final parser = LRCMixedParser(CommonTokenStream(lexer));
  parser.removeErrorListeners();
  parser.addErrorListener(errors);
  final visitor = LrcHandler();
  visitor.visit(parser.lrcFile());
  return visitor.getResult(errors.errors);
}

Object lineSignature(Iterable<LrcLine> lines) => [
      for (final line in lines)
        [
          line.timestamp.inMicroseconds,
          line.text,
          for (final word in line.words)
            [word.timestamp.inMicroseconds, word.text]
        ]
    ];

Object signature(LrcFile x) => [
      x.type,
      x.tags,
      lineSignature(x.lines),
      for (final error in x.errors)
        [error.line, error.column, error.message, error.invalidCharacter]
    ];

void main() {
  test('valid mixed records keep document-wide semantics and exact diagnostics',
      () {
    const input = '[ti:先頭]\r\n[ti:最後]\r\n'
        '[00:01.12345] Normal 🌱\r\n'
        '[00:03.00]<00:03.00>A<00:02.50>B\r\n'
        '[ar:Late tag]\r\n[00:05.00]\r\n';
    final fast = parseLegacyRecords(input);
    expect(fast, isNotNull);
    final expected = document(input);
    expect(signature(fast!), signature(expected));
    expect(signature(LrcParser.parseString(input)), signature(expected));
    expect(fast.type, LrcType.hybrid);
    expect(fast.tags['ti'], '最後');
    expect(fast.tags['ar'], 'Late tag');
    expect(fast.errors.any((e) => e.message.contains('Duplicate tag key')),
        isTrue);
    expect(fast.errors.any((e) => e.message.contains('precision too high')),
        isTrue);
    expect(fast.errors.any((e) => e.message.contains('flow error')), isTrue);
    expect(lineSignature(LrcParser.parseLyricsOnly(input)),
        lineSignature(expected.lines));
  });

  test('malformed/recovered records retain the full legacy path', () {
    for (final input in [
      '[00:01.00Broken\n[00:02.00]OK',
      '[00:01.00]<00:02.00broken',
      '[00:01.00]one[00:02.00]two',
      '[ti:Tag]]\n[00:02.00]OK',
      'unexpected text\n[00:02.00]OK',
      '[ti:unfinished',
    ]) {
      expect(parseLegacyRecords(input), isNull, reason: input);
      expect(
          signature(LrcParser.parseString(input)), signature(document(input)),
          reason: input);
    }
  });

  test('enhanced repeated leading timestamps replay all explicit word clocks',
      () {
    const input = '[00:10.00][00:30.00][00:30.00]'
        '<00:10.10>A<00:10.20>B<00:10.80>';
    final fast = parseLegacyRecords(input);
    expect(fast, isNotNull);
    final result = LrcParser.parseString(input);
    expect(signature(result), signature(document(input)));
    expect(result.type, LrcType.extended);
    expect(result.lines.map((l) => l.timestamp.inMilliseconds),
        [10000, 30000, 30000]);
    for (var i = 0; i < result.lines.length; i++) {
      final line = result.lines[i];
      final shift = i == 0 ? 0 : 20000;
      expect(line.text, 'AB');
      expect(line.words.map((w) => w.timestamp.inMilliseconds),
          [10100 + shift, 10200 + shift, 10800 + shift]);
      expect(line.words.map((w) => w.text), ['A', 'B', '']);
    }
    expect(identical(result.lines[1].words, result.lines[2].words), isFalse);
    expect(result.errors, isEmpty);
    expect(lineSignature(LrcParser.parseLyricsOnly(input)),
        lineSignature(result.lines));
  });

  test('equal-start words and explicit consecutive/terminal markers survive',
      () {
    const input = '[00:01.00]<00:01.00>A<00:01.00>B<00:01.25>'
        '<00:01.50>C<00:01.75>';
    final line = LrcParser.parseString(input).lines.single;
    expect(line.text, 'ABC');
    expect(line.words.map((w) => w.text), ['A', 'B', '', 'C', '']);
    expect(line.words.map((w) => w.timestamp.inMilliseconds),
        [1000, 1000, 1250, 1500, 1750]);
    expect(signature(LrcParser.parseString(input)), signature(document(input)));
    final plain = LrcParser.parseString('[00:02.00]plain').lines.single;
    expect(plain.words.length, 1);
  });

  test('shortcuts preserve header-only and body behavior', () {
    const input = '[ti:Title]\n[ar:Artist]\n[00:01.00]Line\n'
        '[ti:Late]\n[00:02.00]<00:02.00>Word<00:02.40>';
    expect(LrcParser.parseTagsOnly(input), {'ti': 'Title', 'ar': 'Artist'});
    expect(LrcParser.parseLyricsOnly('[ti:header only]'), isEmpty);
    expect(lineSignature(LrcParser.parseLyricsOnly(input)),
        lineSignature(LrcParser.parseString(input).lines));
    expect(
        LrcParser.parseLyricsOnly('[ti:bad\n[00:01.00]OK').single.text, 'OK');
  });

  final sharedFile = File('grammar/test/subtitle_cases.json');
  test('all shared LRC normal and enhanced fixtures match document output', () {
    if (!sharedFile.existsSync()) return;
    final cases = jsonDecode(sharedFile.readAsStringSync()) as List;
    for (final item in cases.cast<Map<String, dynamic>>()) {
      if (item['format'] != 'normal' && item['format'] != 'enhanced') continue;
      final source = item['source'] as String;
      final expected = signature(document(source));
      expect(signature(LrcParser.parseString(source)), expected,
          reason: '${item['format']} / ${item['name']}');
    }
  });

  test('seeded short mixed documents preserve tolerant legacy output', () {
    final rng = Random(921);
    const records = [
      '',
      ' ',
      '[ti:題名]',
      '[ar:Artist]',
      '[00:01.00]normal 🎧',
      '[00:02.00][00:04.00]repeat',
      '[00:03.00]<00:03.00>word<00:03.25>time<00:03.50>',
      '[00:03.00][00:09.00]<00:03.00>A<00:03.30>',
      '[00:04.00] pre<00:04.50>text',
      '[00:05.00]a < b [note]',
      '[00:06.123456]precise',
      '[00:08.00]',
      '[00:09.00]<00:08.00>backward',
      '[00:01.00broken',
      '[ti:bad',
      '[00:02.00]a[00:03.00]b',
      'untimed',
    ];
    for (var i = 0; i < 100; i++) {
      final separator = ['\n', '\r\n', '\r'][rng.nextInt(3)];
      final lines = List.generate(
          1 + rng.nextInt(5), (_) => records[rng.nextInt(records.length)]);
      final input = (rng.nextBool() ? '\uFEFF' : '') +
          lines.join(separator) +
          (rng.nextBool() ? separator : '');
      expect(
          signature(LrcParser.parseString(input)), signature(document(input)),
          reason: jsonEncode(input));
    }
  });

  test('large clean legacy files use the validated fast path', () {
    final input = List.generate(2000, (i) {
      final seconds = (i ~/ 100).toString().padLeft(2, '0');
      final fraction = (i % 100).toString().padLeft(2, '0');
      final clock = '00:$seconds.$fraction';
      return i.isEven ? '[$clock]line' : '[$clock]<$clock>word';
    }).join('\n');
    final fast = parseLegacyRecords(input);
    expect(fast, isNotNull);
    expect(fast!.lines.length, 2000);
    expect(fast.type, LrcType.hybrid);
    expect(fast.errors, isEmpty);
    expect(lineSignature(LrcParser.parseLyricsOnly(input)),
        lineSignature(fast.lines));
  });
}
