import 'dart:convert';

import 'package:lrc_parser/lrc_parser.dart';

List<Object?>? _time(LyricsTimestamp? t) => t == null
    ? null
    : [
        t.line,
        t.column,
        t.raw,
        t.start?.inMicroseconds,
        t.duration?.inMicroseconds,
        t.offset?.inMicroseconds,
        t.flag,
      ];

/// Includes every public model field and original source position.
String modelSignature(LyricsParseResult parsed) => jsonEncode([
      for (final entry in parsed.entries)
        if (entry is LyricsMetadata)
          ['meta', entry.line, entry.column, entry.key, entry.value]
        else if (entry is LyricsLine)
          [
            'line',
            entry.line,
            entry.column,
            entry.singer,
            entry.attributes,
            entry.text,
            entry.timestamps.map(_time).toList(),
            entry.segments.map((s) => [s.text, _time(s.timestamp)]).toList(),
          ],
      for (final d in parsed.diagnostics)
        ['issue', d.code, d.line, d.column, d.message],
    ]);
