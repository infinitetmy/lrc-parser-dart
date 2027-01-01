import 'package:lrc_parser/lrc_parser.dart';
import 'package:test/test.dart';

Duration ms(int value) => Duration(milliseconds: value);
LyricsTimestamp clock(int start, {int? duration, int? flag, int? offset}) =>
    LyricsTimestamp.create(
        start: ms(start),
        duration: duration == null ? null : ms(duration),
        flag: flag,
        offset: offset == null ? null : ms(offset));
LyricsSegment word(String text, int time,
        {int? duration, int? flag, int? offset}) =>
    LyricsSegment.create(text,
        timestamp: clock(time, duration: duration, flag: flag, offset: offset));

LyricsLine timedCue(int at) => LyricsLine.create(
    timestamps: [clock(at)],
    segments: [word('A', at + 100), word('', at + 500)]);

void main() {
  test('metadata mutation, filtered cue indices, immutable snapshot', () {
    final editor = LyricsDocumentEditor();
    editor.addMetadata('ti', 'First');
    editor.addMetadata('ti', 'Duplicate');
    editor.addLine(start: ms(1000), text: 'A');
    editor.appendEntry(LyricsMetadata.create('ar', 'Later'));
    editor.insertCue(1, LyricsLine.cue(start: ms(2000), text: 'B'));
    final initial = editor.snapshot();
    editor.upsertMetadata('ti', 'Updated');
    expect(
        editor.metadata.map((m) => m.value), ['Updated', 'Duplicate', 'Later']);
    editor.replaceMetadata(1, 'al', 'Album');
    expect(editor.removeMetadata('al'), 1);
    editor.replaceCue(0, LyricsLine.cue(start: ms(1000), text: 'Changed'));
    expect(editor.removeCueAt(1).text, 'B');
    expect(initial.cues.map((l) => l.text), ['A', 'B']);
    expect(
        initial.metadata.map((m) => m.value), ['First', 'Duplicate', 'Later']);
    expect(() => initial.entries.clear(), throwsUnsupportedError);
    expect(editor.serialize(to: LyricsFormat.normal).isSuccess, isTrue);
  });

  for (final format in [
    LyricsFormat.normal,
    LyricsFormat.enhanced,
    LyricsFormat.walaoke
  ]) {
    test('create plain timed line from scratch in $format', () {
      final editor = LyricsDocumentEditor(format: format);
      editor.addMetadata('ti', 'Synthetic');
      editor.addLine(
          start: ms(1250),
          text: '字😀',
          singer: format == LyricsFormat.walaoke ? 'F:' : null);
      final output = editor.serialize();
      expect(output.isSuccess, isTrue,
          reason: output.issues.map((i) => i.message).join('; '));
      final parsed = parseLyrics(output.output!, format: format);
      expect(parsed.lines.single.text, '字😀');
      expect(parsed.lines.single.timestamps.single.start, ms(1250));
      expect(parsed.metadata.single.value, 'Synthetic');
    });
  }

  for (final format in [LyricsFormat.qrc, LyricsFormat.krc]) {
    test('create explicit line and word timing in $format', () {
      final editor = LyricsDocumentEditor(format: format);
      editor.addLine(start: ms(1000), duration: ms(1000), segments: [
        word('字😀', 1100,
            duration: 500,
            flag: format == LyricsFormat.krc ? 1 : null,
            offset: format == LyricsFormat.krc ? 100 : null),
      ]);
      final output = editor.serialize();
      expect(output.isSuccess, isTrue,
          reason: output.issues.map((i) => i.message).join('; '));
      final parsed = parseLyrics(output.output!, format: format);
      expect(parsed.lines.single.timestamps.single.duration, ms(1000));
      expect(parsed.subtimestamps.single.start, ms(1100));
      expect(parsed.subtimestamps.single.duration, ms(500));
      if (format == LyricsFormat.krc) {
        expect(parsed.subtimestamps.single.offset, ms(100));
        expect(parsed.subtimestamps.single.flag, 1);
      }
    });
  }

  for (final format in [
    LyricsFormat.srt,
    LyricsFormat.webvtt,
    LyricsFormat.ass
  ]) {
    test('create explicit cue intervals in $format', () {
      final editor = LyricsDocumentEditor(format: format);
      editor.addLine(
          start: ms(1000),
          duration: ms(2000),
          text: 'A\nB',
          attributes: format == LyricsFormat.ass
              ? {'ass.layer': '2'}
              : {'cue.identifier': '7'});
      final output = editor.serialize();
      expect(output.isSuccess, isTrue,
          reason: output.issues.map((i) => i.message).join('; '));
      final parsed = parseLyrics(output.output!, format: format);
      expect(parsed.lines.single.timestamps.single.duration, ms(2000));
      expect(parsed.lines.single.text,
          format == LyricsFormat.ass ? r'A\NB' : 'A\nB');
      expect(
          parsed.lines.single.attributes[
              format == LyricsFormat.ass ? 'ass.layer' : 'cue.identifier'],
          format == LyricsFormat.ass ? '2' : '7');
    });
  }

  test(
      'strict model serialization requires explicit durations and rejects invalid clocks',
      () {
    final editor = LyricsDocumentEditor();
    editor.addLine(start: ms(1000), text: 'A');
    final missing = editor.serialize(to: LyricsFormat.srt);
    expect(missing.isSuccess, isFalse);
    expect(missing.issues.single.code,
        LyricsConversionIssueCode.missingLineDuration);
    expect(
        editor
            .serialize(to: LyricsFormat.srt, lineDuration: (_, __) => ms(1000))
            .isSuccess,
        isTrue);
    editor.addLine(start: ms(-1), text: 'Invalid');
    final invalid = editor.serialize();
    expect(invalid.isSuccess, isFalse);
    expect(
        invalid.issues
            .any((i) => i.code == LyricsConversionIssueCode.invalidTiming),
        isTrue);
  });

  test(
      'relative enhanced words and empty terminal markers collapse only adjacent cues',
      () {
    final editor = LyricsDocumentEditor();
    editor.addCue(timedCue(1000));
    editor.addCue(timedCue(3000));
    editor.appendEntry(LyricsMetadata.create('ar', 'Barrier'));
    editor.appendEntry(timedCue(5000));
    final collapsed = editor.serialize(collapseRepeatedLrc: true);
    expect(collapsed.isSuccess, isTrue);
    final parsed = parseLyrics(collapsed.output!);
    expect(parsed.lines.length, 2);
    expect(parsed.lines.first.timestamps.map((t) => t.start),
        [ms(1000), ms(3000)]);
    expect(parsed.lines.first.subtimestamps.map((t) => t.start),
        [ms(1100), ms(1500)]);
    expect(parsed.lines.first.segments.last.text, '');
    expect(parsed.entries[1], isA<LyricsMetadata>());
    final separate = parseLyrics(editor.serialize().output!);
    expect(separate.lines.length, 3);
  });

  test(
      'collapse preserves tie/source order and rejects differing relative words',
      () {
    final editor = LyricsDocumentEditor();
    editor.addCue(timedCue(1000));
    editor.addCue(LyricsLine.create(
        timestamps: [clock(1000)],
        segments: [word('A', 1200), word('', 1500)]));
    editor.addCue(timedCue(1000));
    final parsed =
        parseLyrics(editor.serialize(collapseRepeatedLrc: true).output!);
    expect(parsed.lines.length, 3);
    expect(parsed.lines.map((l) => l.subtimestamps.first.start),
        [ms(1100), ms(1200), ms(1100)]);
  });

  test('shift and scale update absolute/relative clocks atomically', () {
    final editor = LyricsDocumentEditor(format: LyricsFormat.krc);
    editor.addLine(
        start: ms(1000),
        duration: ms(500),
        segments: [word('A', 1100, duration: 200, offset: 100, flag: 1)]);
    editor.shiftBy(ms(100));
    editor.scaleBy(2);
    final cue = editor.cues.single;
    expect(cue.timestamps.single.start, ms(2200));
    expect(cue.timestamps.single.duration, ms(1000));
    expect(cue.subtimestamps.single.start, ms(2400));
    expect(cue.subtimestamps.single.duration, ms(400));
    expect(cue.subtimestamps.single.offset, ms(200));
    expect(cue.subtimestamps.single.flag, 1);
    expect(() => editor.shiftBy(ms(-3000)), throwsRangeError);
    expect(editor.cues.single.timestamps.single.start, ms(2200));
    expect(editor.serialize().isSuccess, isTrue);
  });

  test('edited native VTT retains header, notes, markup and cue settings', () {
    final editor = LyricsDocumentEditor.fromSource(
        'WEBVTT Demo\n\nNOTE comment\n\ncue-a\n00:01.000 --> 00:02.000 align:start\n<b>A</b>',
        format: LyricsFormat.webvtt);
    editor.shiftBy(ms(1000));
    final result = editor.serialize();
    expect(result.isSuccess, isTrue,
        reason: result.issues.map((i) => i.message).join('; '));
    final parsed = parseLyrics(result.output!, format: LyricsFormat.webvtt);
    expect(parsed.lines.single.attributes,
        {'cue.identifier': 'cue-a', 'cue.settings': 'align:start'});
    expect(parsed.lines.single.text, '<b>A</b>');
    expect(parsed.metadata.map((m) => m.value), ['Demo', 'NOTE comment']);
    expect(parsed.timestamps.single.start, ms(2000));
  });

  test(
      'edited native ASS preserves event fields, raw control and style metadata',
      () {
    final editor = LyricsDocumentEditor.fromSource(
        '[Script Info]\nTitle: Synthetic\n[Events]\nFormat: Layer, Start, End, Style, Text\n'
                'Dialogue: 1,0:00:01.00,0:00:02.00,Custom,' +
            r'{\k20}A',
        format: LyricsFormat.ass);
    editor.shiftBy(ms(1000));
    final result = editor.serialize();
    expect(result.isSuccess, isTrue,
        reason: result.issues.map((i) => i.message).join('; '));
    final parsed = parseLyrics(result.output!, format: LyricsFormat.ass);
    expect(parsed.lines.single.attributes,
        {'ass.layer': '1', 'ass.style': 'Custom'});
    expect(parsed.lines.single.text, r'{\k20}A');
    expect(parsed.metadata.any((m) => m.value == 'Title: Synthetic'), isTrue);
    expect(parsed.timestamps.single.start, ms(2000));
  });

  test('malformed and wrapped QRC source cannot silently enter the editor', () {
    expect(
        () => LyricsDocumentEditor.fromSource('[ar:unfinished',
            format: LyricsFormat.normal),
        throwsA(isA<LyricsDocumentException>()));
    const q = '<?xml version="1.0"?>\n<QrcInfos><LyricInfo>'
        '<Lyric_1 LyricContent="[1000,200]A(1000,200)" />\n</LyricInfo></QrcInfos>';
    expect(() => LyricsDocumentEditor.fromSource(q, format: LyricsFormat.qrc),
        throwsA(isA<LyricsDocumentException>()));
  });
  test('field-preserving edits and explicit timed word replacement', () {
    final editor = LyricsDocumentEditor();
    editor.addCue(timedCue(1000));
    editor.addLine(start: ms(3000), text: 'Plain');
    editor.updateCue(0, timestamps: [clock(1100)]);
    expect(editor.cues[0].subtimestamps.first.start, ms(1100));
    expect(() => editor.replaceCueText(0, 'Lost'), throwsStateError);
    editor.shiftCueBy(0, ms(200));
    expect(editor.cues[0].timestamps.single.start, ms(1300));
    expect(editor.cues[0].subtimestamps.first.start, ms(1300));
    expect(editor.cues[1].timestamps.single.start, ms(3000));
    editor.replaceCueText(1, 'Changed');
    expect(editor.cues[1].text, 'Changed');
    editor.updateCue(0, segments: [word('Replacement', 1300)]);
    expect(editor.cues[0].text, 'Replacement');
  });
  test(
      'raw parser overflow and excess precision cannot silently enter model editor',
      () {
    expect(
        () => LyricsDocumentEditor.fromSource('[9223372036854775807:00.00]x',
            format: LyricsFormat.normal),
        throwsA(isA<LyricsDocumentException>()));
    final parsed = parseLyrics('[0:01.1234567]x', format: LyricsFormat.normal);
    expect(() => LyricsDocumentEditor.fromParsed(parsed),
        throwsA(isA<LyricsDocumentException>()));
    final strict = serializeLyricsEntries(parsed.entries,
        from: LyricsFormat.normal, to: LyricsFormat.normal);
    expect(strict.isSuccess, isFalse);
    expect(
        strict.issues
            .any((i) => i.code == LyricsConversionIssueCode.precisionLoss),
        isTrue);
    final permitted = serializeLyricsEntries(parsed.entries,
        from: LyricsFormat.normal,
        to: LyricsFormat.normal,
        lossPolicy: LyricsLossPolicy.allow);
    expect(permitted.isSuccess, isTrue);
    expect(permitted.issues.single.severity, LyricsConversionSeverity.warning);
  });
  test('collapse cannot hide excess precision in a discarded repeated word',
      () {
    final parsed =
        parseLyrics('[0:01.00]<0:01.100000>A\n[0:02.00]<0:02.1000001>A');
    final doc = LyricsDocument(entries: parsed.entries);
    final result = doc.serialize(collapseRepeatedLrc: true);
    expect(result.output, isNull);
    expect(
        result.issues
            .any((i) => i.code == LyricsConversionIssueCode.precisionLoss),
        isTrue);
  });
  test('expand repeated occurrences preserves source order and word offsets',
      () {
    final original = LyricsDocument.fromSource(
        '[ti:Example]\n[00:10.00][00:30.00]<00:10.25>A<00:10.80>\n'
        '[ar:Barrier]\n[00:40.00]B',
        format: LyricsFormat.enhanced);
    final expanded = original.expandedOccurrences();
    expect(original.cues.first.timestamps.length, 2);
    expect(expanded.cues.length, 3);
    expect(expanded.cues.map((l) => l.timestamps.single.start),
        [ms(10000), ms(30000), ms(40000)]);
    expect(expanded.cues.elementAt(1).subtimestamps.map((t) => t.start),
        [ms(30250), ms(30800)]);
    expect(expanded.cues.elementAt(1).segments.last.text, '');
    expect(expanded.entries[3], isA<LyricsMetadata>());
    final linear = expanded.serialize();
    expect(linear.isSuccess, isTrue);
    final parsed = parseLyrics(linear.output!);
    expect(parsed.lines.length, 3);
    expect(parsed.lines.every((l) => l.timestamps.length == 1), isTrue);
    final collapsed = expanded.serialize(collapseRepeatedLrc: true);
    expect(collapsed.isSuccess, isTrue);
    expect(parseLyrics(collapsed.output!).lines.first.timestamps.length, 2);
  });

  test('expansion refuses a negative shifted word clock', () {
    final doc = LyricsDocument(entries: [
      LyricsLine.create(
          timestamps: [clock(10000), clock(1000)], segments: [word('A', 100)])
    ]);
    expect(doc.expandedOccurrences, throwsA(isA<LyricsDocumentException>()));
    expect(doc.cues.single.timestamps.length, 2);
  });
}
