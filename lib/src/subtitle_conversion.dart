part of 'conversion.dart';

bool _isSubtitle(LyricsFormat f) =>
    f == LyricsFormat.srt || f == LyricsFormat.webvtt || f == LyricsFormat.ass;

Map<String, String> _orderedAttributes(Map<String, String> attrs) {
  final keys = attrs.keys.toList()..sort();
  return {for (final k in keys) k: attrs[k]!};
}

// Subtitle markup syntax varies across formats. Only ASS hard line breaks
// have a direct text-model mapping here. Do not silently rewrite style or
// karaoke controls.
String? _subtitleTextForTarget(_Converter c, LyricsLine line) {
  var text = line.text;
  if (c.from == c.to && _isSubtitle(c.from)) {
    return c.to == LyricsFormat.ass
        ? text.replaceAll(RegExp(r'\r\n?|\n'), r'\N')
        : text;
  }
  if (c.from == LyricsFormat.ass) {
    if (text.contains(RegExp(r'\{\\[^}]*\}|\\[nh]'))) {
      c.issue(LyricsConversionIssueCode.unsupportedMarkup,
          'ASS override, karaoke, soft-break or hard-space controls require manual conversion.',
          line: line.line, column: line.column);
      return null;
    }
    text = text.replaceAll(r'\N', '\n');
  } else if (_isSubtitle(c.from) && text.contains(RegExp(r'<[^>]+>'))) {
    c.issue(LyricsConversionIssueCode.unsupportedMarkup,
        'Subtitle markup may be rendered differently by the target.',
        loss: true, line: line.line, column: line.column);
  }

  if (!_isSubtitle(c.to) && text.contains(RegExp(r'[\r\n]'))) {
    c.issue(LyricsConversionIssueCode.flattenedText,
        'Target has no multiline cue body; line breaks will become spaces.',
        loss: true, line: line.line, column: line.column);
    text = text.replaceAll(RegExp(r'\r\n?|\n'), ' ');
  }
  if (c.to == LyricsFormat.ass) {
    if (text.contains(RegExp(r'\{\\[^}]*\}|\\[Nnh]'))) {
      c.issue(LyricsConversionIssueCode.unsupportedMarkup,
          'Literal text conflicts with ASS control syntax.',
          line: line.line, column: line.column);
      return null;
    }
    text = text.replaceAll(RegExp(r'\r\n?|\n'), r'\N');
  }
  return text;
}

class _SubtitleWriter {
  final _Converter c;
  final List<String> output;
  final List<Object?> expected;
  int counter = 0;
  bool nativeAss = false;
  bool vttHeaderOpen = false;
  String assSection = '';
  List<String>? assFields;
  bool get sameFormat => c.from == c.to;
  static const assDefaults = <String, String>{
    'layer': '0',
    'style': 'Default',
    'name': '',
    'marginl': '0',
    'marginr': '0',
    'marginv': '0',
    'effect': '',
    'marked': 'Marked=0',
  };
  static const canonicalFields = <String>[
    'layer',
    'start',
    'end',
    'style',
    'name',
    'marginl',
    'marginr',
    'marginv',
    'effect',
    'text'
  ];
  _SubtitleWriter(this.c, this.output, this.expected);

  void begin(Iterable<LyricsEntry> entries) {
    nativeAss = sameFormat &&
        c.to == LyricsFormat.ass &&
        entries
            .whereType<LyricsMetadata>()
            .any((e) => e.key.startsWith('ass.'));
    if (c.to == LyricsFormat.webvtt) {
      output.add('WEBVTT');
      vttHeaderOpen = true;
    } else if (c.to == LyricsFormat.ass) {
      if (nativeAss) return;
      assFields = canonicalFields;
      const rows = <List<String>>[
        ['ass.section', '[Script Info]'],
        ['ass.property', 'ScriptType: v4.00+'],
        ['ass.section', '[V4+ Styles]'],
        [
          'ass.format',
          'Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding'
        ],
        [
          'ass.property',
          'Style: Default,Arial,20,&H00FFFFFF,&H000000FF,&H00000000,&H00000000,0,0,0,0,100,100,0,0,1,2,0,2,10,10,10,1'
        ],
        ['ass.section', '[Events]'],
        [
          'ass.format',
          'Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text'
        ],
      ];
      for (final row in rows) {
        output.add(row[1]);
        expected.add(['metadata', row[0], row[1]]);
      }
    }
  }

  void _flushVttHeader() {
    if (vttHeaderOpen) {
      output.add('');
      vttHeaderOpen = false;
    }
  }

  void finish() => _flushVttHeader();

  // Retain native metadata records in their original model order. Final
  // target parsing verifies that moving or editing a record is representable.
  bool metadata(LyricsMetadata entry) {
    if (!sameFormat) return false;
    if (c.to == LyricsFormat.webvtt &&
        entry.key == 'webvtt.header' &&
        vttHeaderOpen) {
      output.add(entry.value);
      expected.add(['metadata', entry.key, entry.value]);
      return true;
    }
    if (c.to == LyricsFormat.webvtt && entry.key == 'webvtt.block') {
      _flushVttHeader();
      output.add(entry.value + '\n');
      expected.add(['metadata', entry.key, entry.value]);
      return true;
    }
    const assKeys = {
      'ass.section',
      'ass.format',
      'ass.property',
      'ass.comment',
      'ass.raw'
    };
    if (nativeAss && assKeys.contains(entry.key)) {
      final value = entry.value;
      if (entry.key == 'ass.section') {
        assSection = value
            .trim()
            .replaceFirst('[', '')
            .replaceFirst(']', '')
            .trim()
            .toLowerCase();
        assFields = null;
      }
      if (entry.key == 'ass.format' && assSection == 'events') {
        final colon = value.indexOf(':');
        if (colon >= 0) {
          final fields = value
              .substring(colon + 1)
              .split(',')
              .map((e) => e.trim().toLowerCase())
              .toList();
          if (fields.isNotEmpty &&
              fields.last == 'text' &&
              fields.contains('start') &&
              fields.contains('end') &&
              fields.toSet().length == fields.length) {
            assFields = fields;
          }
        }
      }
      output.add(value);
      expected.add(['metadata', entry.key, value]);
      return true;
    }
    return false;
  }

  void line(LyricsLine line) {
    _flushVttHeader();
    if (line.singer != null) {
      c.issue(LyricsConversionIssueCode.droppedSpeaker,
          'Subtitle writer has no Walaoke speaker field.',
          loss: true, line: line.line, column: line.column);
    }
    if (line.subtimestamps.isNotEmpty) {
      c.issue(LyricsConversionIssueCode.droppedWordTiming,
          'Subtitle writer supports cue intervals, not word timings.',
          loss: true, line: line.line, column: line.column);
    }

    final text = _subtitleTextForTarget(c, line);
    if (text == null) return;
    final attrs = line.attributes;
    for (final key in attrs.keys) {
      final nativeSettings = sameFormat &&
          key == 'cue.settings' &&
          (c.to == LyricsFormat.srt || c.to == LyricsFormat.webvtt);
      final nativeAssField = sameFormat &&
          c.to == LyricsFormat.ass &&
          key.startsWith('ass.') &&
          (assFields?.contains(key.substring(4)) ?? false);
      if (!nativeSettings &&
          !nativeAssField &&
          (key != 'cue.identifier' || c.to == LyricsFormat.ass)) {
        c.issue(LyricsConversionIssueCode.droppedCueAttribute,
            'Target cannot retain cue attribute: ' + key,
            loss: true, line: line.line, column: line.column);
      }
    }

    for (final t in line.timestamps) {
      counter++;
      final originalStart = t.start?.inMicroseconds;
      final supplied = c._resolveLine(line, t);
      if (supplied == null) {
        c.at(LyricsConversionIssueCode.missingLineDuration,
            'Subtitle target requires a cue duration.', t);
        continue;
      }
      if (originalStart == null ||
          supplied <= Duration.zero ||
          originalStart + supplied.inMicroseconds <= originalStart) {
        c.at(LyricsConversionIssueCode.invalidTiming,
            'Subtitle cue must have a valid start and positive duration.', t);
        continue;
      }
      final start = c._time(t);
      final end = c._time(t,
          duration:
              Duration(microseconds: originalStart + supplied.inMicroseconds));
      if (start == null || end == null || end <= start) {
        c.at(LyricsConversionIssueCode.invalidTiming,
            'Cue interval cannot be represented at target precision.', t);
        continue;
      }
      final targetAttrs = <String, String>{};
      final begin = _clock(start), finish = _clock(end);
      if (c.to == LyricsFormat.ass) {
        final fields = assFields;
        if (fields == null) {
          c.at(LyricsConversionIssueCode.unsupportedFormat,
              'ASS cue requires a valid Events Format declaration.', t);
          continue;
        }
        final values = <String>[];
        for (final field in fields) {
          if (field == 'start') {
            values.add(begin);
          } else if (field == 'end') {
            values.add(finish);
          } else if (field == 'text') {
            values.add(text);
          } else {
            final key = 'ass.' + field;
            final value =
                (sameFormat ? attrs[key] : null) ?? assDefaults[field];
            if (value == null || value.contains(RegExp(r'[\r\n,]'))) {
              c.at(LyricsConversionIssueCode.unsupportedFormat,
                  'Missing or unrepresentable ASS event field: ' + field, t);
              break;
            }
            targetAttrs[key] = value;
            values.add(value);
          }
        }
        if (values.length != fields.length) continue;
        output.add('Dialogue: ' + values.join(','));
      } else {
        var id = attrs['cue.identifier'];
        if (c.to == LyricsFormat.srt) {
          if (id != null &&
              (!RegExp(r'^[0-9]+$').hasMatch(id) ||
                  (int.tryParse(id) ?? 0) <= 0)) {
            c.at(LyricsConversionIssueCode.droppedCueAttribute,
                'SRT requires a positive numeric cue index.', t,
                loss: true);
            id = null;
          }
          id ??= counter.toString();
        }
        if (id != null) targetAttrs['cue.identifier'] = id;
        final settings = sameFormat ? attrs['cue.settings'] : null;
        if (settings != null) targetAttrs['cue.settings'] = settings;
        final payload = <String>[
          if (id != null) id,
          begin + ' --> ' + finish + (settings == null ? '' : ' ' + settings),
          if (text.isNotEmpty) text,
          ''
        ];
        output.add(payload.join('\n'));
      }
      expected.add([
        'line',
        null,
        [
          [start, end - start, null, null]
        ],
        [
          if (text.isNotEmpty) [text, null]
        ],
        _orderedAttributes(targetAttrs)
      ]);
    }
  }

  String _clock(int us) {
    final hours = us ~/ 3600000000;
    final minutes = (us ~/ 60000000) % 60;
    final seconds = (us ~/ 1000000) % 60;
    final ass = c.to == LyricsFormat.ass;
    final fraction = (us % 1000000) ~/ (ass ? 10000 : 1000);
    final sep = c.to == LyricsFormat.srt ? ',' : '.';
    return hours.toString().padLeft(ass ? 1 : 2, '0') +
        ':' +
        minutes.toString().padLeft(2, '0') +
        ':' +
        seconds.toString().padLeft(2, '0') +
        sep +
        fraction.toString().padLeft(ass ? 2 : 3, '0');
  }
}
