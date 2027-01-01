import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

import '../benchmark/model_signature.dart';

LyricsParseResult equivalent(
  String source,
  LyricsFormat format, [
  LyricsParseScope scope = LyricsParseScope.all,
  LyricsMetadataStrategy metadataStrategy = LyricsMetadataStrategy.completeScan,
]) {
  final full = parseLyrics(
    source,
    format: format,
    scope: scope,
    metadataStrategy: metadataStrategy,
  );
  final fast = parseLyrics(
    source,
    format: format,
    scope: scope,
    metadataStrategy: metadataStrategy,
    strategy: LyricsParseStrategy.recordLocal,
  );
  // Compare serialized models without leaking raw source in assertion output.
  expect(modelSignature(fast) == modelSignature(full), isTrue);
  if (scope == LyricsParseScope.metadataOnly ||
      format != LyricsFormat.normal && format != LyricsFormat.enhanced) {
    expect(fast.strategy, LyricsParseStrategy.document);
  }
  return fast;
}

void main() {
  for (final format in [LyricsFormat.normal, LyricsFormat.enhanced]) {
    test('$format accepts valid records and preserves original positions', () {
      final s = '\uFEFF[ti:音🎧]\r\n\r[0:00.00] [00:02.001]A🎤'
          '<00:02.01>字<0:02.100>\r\n[ar:遅い]\n[offset:+10]\n'
          '[100:59.123456]Z\n[0:04.00]\n[ti:重複]';
      final actual = equivalent(s, format);
      expect(actual.strategy, LyricsParseStrategy.recordLocal);
      expect(actual.metadata.length, 4);
      expect(actual.lines.length, 3);
      expect(actual.lines.first.line, 3);
      expect(actual.lines.first.timestamps.length, 2);
      expect(
        actual.lines.first.timestamps.last.start,
        const Duration(seconds: 2, milliseconds: 1),
      );
      if (format == LyricsFormat.enhanced) {
        expect(actual.lines.first.subtimestamps.length, 2);
        expect(actual.lines.first.segments.last.text, isEmpty);
      } else {
        expect(actual.lines.first.subtimestamps, isEmpty);
        expect(actual.lines.first.text.contains('<00:02.01>'), isTrue);
      }
      expect(
        equivalent(s, format, LyricsParseScope.lyricsOnly).strategy,
        LyricsParseStrategy.recordLocal,
      );
      equivalent(s, format, LyricsParseScope.metadataOnly);
      equivalent(
        s,
        format,
        LyricsParseScope.metadataOnly,
        LyricsMetadataStrategy.headerOnly,
      );
    });

    test('$format empty and boundary records', () {
      for (final s in [
        '',
        '\n\r\n',
        '\uFEFF',
        ' \t\n\r',
        '\n[00:01.0]x',
        '[00:00.000]x\n',
        '[00:00.000][00:00.000]',
        '[0:59.9]x\r[1:0.0]y',
        '[ti:]\n[ar:duplicate]\n[ar:duplicate]',
        '[0:00.00]<3',
        '[0:00.00]text [annotation] <3',
      ]) {
        final r = equivalent(s, format);
        expect(r.strategy, LyricsParseStrategy.recordLocal,
            reason: jsonEncode(s));
      }
    });

    test('$format preserves recovery and scoped error semantics', () {
      final samples = [
        '[ti:broken\n[0:01.00]ok',
        '[00:01.00]hello[00:02.00]world',
        '[ti:A][ar:B]\n[00:01.00]ok',
        '[00:01.00]]x\r\n[00:60.00]z',
        '[offset:not-a-number]\n[0:03.00]hello',
        'orphan text\n[00:]',
        '[00:01.00]ok<00:02.00',
        '[00:01.00]ok<00:66.00>bad',
        '[ti:🎧][0:01.00]x[offset:bad]\n[ar:late]',
      ];
      for (final s in samples) {
        for (final scope in LyricsParseScope.values) {
          final result = equivalent(s, format, scope);
          if (scope != LyricsParseScope.metadataOnly) {
            expect(result.strategy, LyricsParseStrategy.recordLocal,
                reason: jsonEncode(s));
          }
        }
      }
    });

    test('$format retains the original lazy document tree', () {
      const src = '[ti:Demo]\n[0:01.00]A\n[0:02.00]B';
      final fast = equivalent(src, format);
      final full = parseLyrics(src, format: format);
      expect(fast.strategy, LyricsParseStrategy.recordLocal);
      expect(
        fast.contexts('timedLine').map((n) => n.text),
        full.contexts('timedLine').map((n) => n.text),
      );
      expect(
        fast.contexts('timedLine').map((n) => n.start?.tokenIndex),
        full.contexts('timedLine').map((n) => n.start?.tokenIndex),
      );
      expect(identical(fast.parser, fast.parser), isTrue);
      expect(identical(fast.tree, fast.tree), isTrue);
      expect(modelSignature(fast), modelSignature(full));
    });
  }
  test('isolated damaged rows do not poison following records', () {
    final source = [
      '\uFEFF[ti:Demo]',
      '[00:01.00]start',
      '[00:02.00]a<00:02.30b<00:03.00>c',
      '[00:03.00]joined[00:04.00]end',
      '[offset:bad]',
      '[00:65.00]invalid seconds',
      '[00:05.00]suffix🎧',
      '[ar:late]',
    ].join('\r\n');
    for (final format in [LyricsFormat.normal, LyricsFormat.enhanced]) {
      for (final scope in [LyricsParseScope.all, LyricsParseScope.lyricsOnly]) {
        final result = equivalent(source, format, scope);
        expect(result.strategy, LyricsParseStrategy.recordLocal);
        expect(result.diagnostics, isNotEmpty);
        expect(result.lines.last.text, 'suffix🎧');
        expect(result.lines.last.line, 7);
        final full = parseLyrics(source, format: format, scope: scope);
        expect(result.contexts('timedLine').map((node) => node.text),
            full.contexts('timedLine').map((node) => node.text));
      }
    }
  });
  test('unsupported/multiline envelope formats retain document strategy', () {
    equivalent('[ti:x]\n[0:00.00]F: hi', LyricsFormat.walaoke);
    equivalent('[ti:x]\n[100,200]<0,200,0>x', LyricsFormat.krc);
    const xml =
        '<?xml version="1.0"?>\n<QrcInfos><LyricInfo><Lyric_1 LyricContent="[ti:A]\n[100,200]x(100,200)" />\n</LyricInfo></QrcInfos>';
    for (final scope in LyricsParseScope.values) {
      equivalent(xml, LyricsFormat.qrc, scope);
    }
  });

  final fixtures = File('grammar/test/cases.json');
  test('shared grammar regression fixtures retain models and diagnostics', () {
    for (final c in jsonDecode(fixtures.readAsStringSync()) as List) {
      final name = c['format'];
      final format = LyricsFormat.values.firstWhere(
        (f) => f.toString() == 'LyricsFormat.$name',
        orElse: () => LyricsFormat.enhanced,
      );
      for (final scope in LyricsParseScope.values) {
        equivalent(c['source'], format, scope);
      }
    }
  },
      skip: fixtures.existsSync()
          ? false
          : 'Run git submodule update --init -- grammar');

  test('deterministic mixed boundary corpus', () {
    final random = Random(8147);
    const fragments = [
      '[ti:🎵]',
      '[ar:]',
      '[offset:-1]',
      '[0:1.2]a',
      '[0:02.00]<0:02.0>あ<0:02.2>',
      '[0:03.0][0:04.0]x',
      '[0:04.0]note [live]',
      '[0:60.00]bad',
      '[ti:broken',
      '[0:05.00]💡<3',
      '[0:1.2]A[0:2.3]B',
      '',
      ' ',
      '\uFEFF',
    ];
    const endings = ['\n', '\r\n', '\r'];
    for (var i = 0; i < 64; i++) {
      final s = List.generate(
        1 + random.nextInt(4),
        (_) =>
            fragments[random.nextInt(fragments.length)] +
            endings[random.nextInt(endings.length)],
      ).join();
      for (final format in [LyricsFormat.normal, LyricsFormat.enhanced]) {
        for (final scope in [
          LyricsParseScope.all,
          LyricsParseScope.lyricsOnly,
        ]) {
          equivalent(s, format, scope);
        }
      }
    }
  });
}
