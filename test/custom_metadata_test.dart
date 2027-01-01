import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

void main() {
  const header = '[ti: Song  ]\n[ar:Artist]\n[al:Album]\n[au:Composer]\n'
      '[lr:Lyricist]\n[length:03:45.125]\n[by:Creator]\n[offset:+500]\n'
      '[re:Editor]\n[tool:Fallback]\n[ve:1.2.3]\n[#:Example]\n'
      '[作品-ID:漢字]\n[123custom:digits]\n[x.vendor+key:Value:raw]\n[M:metadata]\n';

  final timed = <LyricsFormat, String>{
    LyricsFormat.normal: '[00:01.00]one',
    LyricsFormat.enhanced: '[00:01.00]<00:01.00>one',
    LyricsFormat.walaoke: '[00:01.00]M:one',
    LyricsFormat.qrc: '[1000,500]one(1000,500)',
    LyricsFormat.krc: '[1000,500]<0,500,0>one',
  };

  for (final pair in timed.entries) {
    test('${pair.key}: custom metadata survives both scopes and output', () {
      final source = header + pair.value + '\n[後記:final]';
      final parsed = parseLyrics(source, format: pair.key);
      expect(parsed.diagnostics, isEmpty);
      expect(parsed.lines.single.text, 'one');
      final meta = parsed.metadataView;
      expect(meta.title, ' Song  ');
      expect(meta.artist, 'Artist');
      expect(meta.album, 'Album');
      expect(meta.author, 'Composer');
      expect(meta.lyricist, 'Lyricist');
      expect(meta.creator, 'Creator');
      expect(meta.tool, 'Editor');
      expect(meta.version, '1.2.3');
      expect(meta.comment, 'Example');
      expect(meta.length, Duration(minutes: 3, seconds: 45, milliseconds: 125));
      expect(meta.offset, Duration(milliseconds: 500));
      expect(meta.rawValue('作品-ID'), '漢字');
      expect(meta.rawValue('123custom'), 'digits');
      expect(meta.rawValue('x.vendor+key'), 'Value:raw');
      expect(meta.rawValue('M'), 'metadata');
      expect(meta.rawValue('後記'), 'final');

      final only = parseLyrics(source, format: pair.key,
          scope: LyricsParseScope.metadataOnly);
      expect(only.metadata.map((m) => [m.key, m.value]).toList(),
          parsed.metadata.map((m) => [m.key, m.value]).toList());
      final head = parseLyrics(source, format: pair.key,
          scope: LyricsParseScope.metadataOnly,
          metadataStrategy: LyricsMetadataStrategy.headerOnly);
      expect(head.metadataView.rawValue('123custom'), 'digits');
      expect(head.metadataView.rawValue('後記'), isNull);
      final body = parseLyrics(source, format: pair.key,
          scope: LyricsParseScope.lyricsOnly);
      expect(body.diagnostics, isEmpty);
      expect(body.lines.single.text, 'one');
      expect(body.metadata, isEmpty);
      expect(readRawLyrics(source, format: pair.key).toSource(), source);
      final out = LyricsDocumentEditor.fromSource(source, format: pair.key)
          .serialize();
      expect(out.isSuccess, isTrue, reason: out.issues.toString());
      expect(parseLyrics(out.output!, format: pair.key).metadataView
          .rawValue('x.vendor+key'), 'Value:raw');
    });
  }

  test('legacy header and record-local parser preserve all keys', () {
    final source = header + '[00:01.00]a\n[後記:final]';
    final tags = LrcParser.parseTagsOnly(source);
    expect(tags['#'], 'Example');
    expect(tags['123custom'], 'digits');
    expect(tags['作品-ID'], '漢字');
    expect(tags['後記'], isNull);
    expect(LrcParser.parseString(source).tags['後記'], 'final');
    final parsed = parseLyrics(source, strategy: LyricsParseStrategy.recordLocal);
    expect(parsed.strategy, LyricsParseStrategy.recordLocal);
    expect(parsed.metadataView.rawValue('作品-ID'), '漢字');
  });

  test('known values are typed, exact raw duplicate keys preserved', () {
    final result = parseLyrics('[ti:first]\n[TI:second]\n[ti:last]\n'
        '[tool:Example]\n[offset:-23]\n[length:00:59]');
    final tags = result.metadataView;
    expect(tags.title, 'last');
    expect(tags.values('ti').toList(), ['first', 'last']);
    expect(tags.rawValue('TI'), 'second');
    expect(tags.tool, 'Example');
    expect(tags.offset, Duration(milliseconds: -23));
    expect(tags.length, Duration(seconds: 59));
    expect(tags.entries.length, 6);
  });

  test('invalid durations are reported rather than coerced', () {
    final result = parseLyrics('[length:03:65]\n[offset:12345678901234567890]');
    expect(result.metadataView.length, isNull);
    expect(result.metadataView.offset, isNull);
    expect(result.diagnostics.map((d) => d.code).toList(),
        ['invalidLength', 'invalidOffset']);
    expect(result.metadataView.rawValue('length'), '03:65');
  });

  test('numeric-only, empty and whitespace keys cannot consume a clock', () {
    final result = parseLyrics('[123:bad]\n[bad key:bad]\n[:empty]\n[00:01.00]ok');
    expect(result.metadata, isEmpty);
    expect(result.lines.single.text, 'ok');
    expect(result.diagnostics, isNotEmpty);
  });

  test('custom raw creation and repair retain metadata names', () {
    final editor = LyricsDocumentEditor(format: LyricsFormat.normal);
    editor.upsertMetadata('作品.ID', '新しい値');
    editor.upsertMetadata('#', 'note');
    expect(editor.metadataView.comment, 'note');
    final serialized = editor.serialize();
    expect(serialized.isSuccess, isTrue);
    expect(serialized.output, contains('[作品.ID:新しい値]'));
    final repair = repairLyrics('[作品-ID:example');
    expect(repair.source, '[作品-ID:example]');
    expect(repair.isValid, isTrue);
  });
}
