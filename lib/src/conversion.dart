import 'dart:convert';

import 'lyrics.dart';

part 'subtitle_conversion.dart';

enum LyricsLossPolicy { reject, allow }

enum LyricsConversionSeverity { error, warning }

enum LyricsConversionIssueCode {
  invalidSource,
  unsupportedFormat,
  missingLineDuration,
  missingWordDuration,
  missingKrcFlag,
  invalidTiming,
  precisionLoss,
  droppedSpeaker,
  droppedLineDuration,
  droppedWordDuration,
  droppedWordTiming,
  droppedKrcFlag,
  incompatibleWordLayout,
  overlappingIntervals,
  resolverFailure,
  outputMismatch,
  droppedMetadata,
  droppedCueAttribute,
  flattenedText,
  unsupportedMarkup,
}

typedef LyricsDurationResolver = Duration? Function(
  LyricsLine line,
  LyricsTimestamp occurrence,
);
typedef LyricsWordDurationResolver = Duration? Function(
  LyricsLine line,
  LyricsTimestamp occurrence,
  LyricsSegment segment,
);

class LyricsConversionIssue {
  final LyricsConversionIssueCode code;
  final LyricsConversionSeverity severity;
  final int? line;
  final int? column;
  final String message;
  const LyricsConversionIssue(
    this.code,
    this.severity,
    this.message, {
    this.line,
    this.column,
  });
}

class LyricsConversionResult {
  /// Null when an error prevents conversion.
  final String? output;
  final List<LyricsConversionIssue> issues;
  LyricsConversionResult._(this.output, List<LyricsConversionIssue> issues)
      : issues = List.unmodifiable(issues);
  bool get isSuccess => output != null;
}

/// Convert decoded lyrics without automatically applying a global offset,
/// inferring timestamps or inventing duration values. Missing durations and
/// KRC word flags require explicit caller input. Lossy conversions require
/// [LyricsLossPolicy.allow], and report warnings.
LyricsConversionResult convertLyrics(
  String source, {
  required LyricsFormat from,
  required LyricsFormat to,
  LyricsLossPolicy lossPolicy = LyricsLossPolicy.reject,
  LyricsDurationResolver? lineDuration,
  LyricsWordDurationResolver? wordDuration,
  int? krcWordFlag,
}) =>
    _Converter(
      from,
      to,
      lossPolicy,
      lineDuration,
      wordDuration,
      krcWordFlag,
    ).convert(source);

/// Serializes an existing typed model through the same validation, writers,
/// loss policy and target grammar verification as string conversion.
/// [from] identifies the model's text/metadata semantics, not a raw document.
/// Same-format model serialization is canonical, not a raw-source round trip.
LyricsConversionResult serializeLyricsEntries(
  Iterable<LyricsEntry> entries, {
  required LyricsFormat from,
  required LyricsFormat to,
  LyricsLossPolicy lossPolicy = LyricsLossPolicy.reject,
  LyricsDurationResolver? lineDuration,
  LyricsWordDurationResolver? wordDuration,
  int? krcWordFlag,
}) =>
    _Converter(from, to, lossPolicy, lineDuration, wordDuration, krcWordFlag)
        .serialize(entries);

/// Checks typed timing fields when opening an edit or building a document.
/// Use [checkOriginalTimestamps] only for unchanged parser output; occurrence
/// expansion preserves raw source spellings while shifting the typed times.
List<LyricsConversionIssue> validateLyricsEntries(Iterable<LyricsEntry> entries,
    {required LyricsFormat format,
    bool checkOriginalTimestamps = false,
    LyricsLossPolicy lossPolicy = LyricsLossPolicy.reject}) {
  final converter = _Converter(format, format, lossPolicy, null, null, null);
  converter._validateEntries(entries,
      checkRaw: checkOriginalTimestamps, canonicalizing: true);
  return List.unmodifiable(converter.issues);
}

class _Converter {
  final LyricsFormat from, to;
  final LyricsLossPolicy policy;
  final LyricsDurationResolver? lineDuration;
  final LyricsWordDurationResolver? wordDuration;
  final int? krcWordFlag;
  final issues = <LyricsConversionIssue>[];
  _Converter(
    this.from,
    this.to,
    this.policy,
    this.lineDuration,
    this.wordDuration,
    this.krcWordFlag,
  );

  bool get millisecond => to == LyricsFormat.qrc || to == LyricsFormat.krc;
  bool get subtitleTarget => _isSubtitle(to);
  bool get durationTarget => millisecond || subtitleTarget;
  int get resolution => to == LyricsFormat.ass
      ? 10000
      : durationTarget
          ? 1000
          : 1;
  bool get keepsWords => to == LyricsFormat.enhanced || millisecond;
  bool get hasErrors =>
      issues.any((i) => i.severity == LyricsConversionSeverity.error);
  bool _supported(LyricsFormat format) =>
      format == LyricsFormat.normal ||
      format == LyricsFormat.enhanced ||
      format == LyricsFormat.walaoke ||
      format == LyricsFormat.qrc ||
      format == LyricsFormat.krc ||
      _isSubtitle(format);

  void issue(
    LyricsConversionIssueCode code,
    String message, {
    bool loss = false,
    int? line,
    int? column,
  }) {
    issues.add(
      LyricsConversionIssue(
        code,
        loss && policy == LyricsLossPolicy.allow
            ? LyricsConversionSeverity.warning
            : LyricsConversionSeverity.error,
        message,
        line: line,
        column: column,
      ),
    );
  }

  void at(
    LyricsConversionIssueCode code,
    String message,
    LyricsTimestamp t, {
    bool loss = false,
  }) =>
      issue(code, message, loss: loss, line: t.line, column: t.column);

  LyricsConversionResult convert(String source) {
    if (!_supported(from) || !_supported(to)) {
      issue(
        LyricsConversionIssueCode.unsupportedFormat,
        'No conversion writer for this format.',
      );
      return LyricsConversionResult._(null, issues);
    }
    final LyricsParseResult parsed;
    try {
      parsed = parseLyrics(
        source,
        format: from,
        strategy: LyricsParseStrategy.recordLocal,
      );
    } catch (_) {
      issue(
        LyricsConversionIssueCode.invalidSource,
        'Source could not be parsed.',
      );
      return LyricsConversionResult._(null, issues);
    }
    for (final d in parsed.diagnostics) {
      issue(
        LyricsConversionIssueCode.invalidSource,
        d.code + ': ' + d.message,
        line: d.line,
        column: d.column,
      );
    }
    if (hasErrors) return LyricsConversionResult._(null, issues);
    try {
      _validateEntries(parsed.entries, checkRaw: true);
    } catch (_) {
      issue(
        LyricsConversionIssueCode.invalidSource,
        'Source timing model could not be read.',
      );
    }
    if (hasErrors) return LyricsConversionResult._(null, issues);
    // An identity conversion is not a normalization operation.
    if (from == to) return LyricsConversionResult._(source, issues);
    return _writeEntries(parsed.entries);
  }

  LyricsConversionResult serialize(Iterable<LyricsEntry> entries) {
    final model = List<LyricsEntry>.of(entries);
    if (!_supported(from) || !_supported(to)) {
      issue(LyricsConversionIssueCode.unsupportedFormat,
          'No conversion writer for this format.');
      return LyricsConversionResult._(null, issues);
    }
    _validateEntries(model, checkRaw: false, canonicalizing: true);
    if (hasErrors) return LyricsConversionResult._(null, issues);
    return _writeEntries(model);
  }

  LyricsConversionResult _writeEntries(Iterable<LyricsEntry> entries) {
    final lines = entries.whereType<LyricsLine>();
    if (!durationTarget) {
      _checkOverlaps(lines.expand((l) => l.timestamps));
      for (final line in lines) {
        _checkOverlaps(line.subtimestamps);
      }
    }
    final output = <String>[];
    final expected = <Object?>[];
    final subtitleWriter =
        subtitleTarget ? _SubtitleWriter(this, output, expected) : null;
    subtitleWriter?.begin(entries);
    for (final e in entries) {
      if (e is LyricsMetadata) {
        if (subtitleWriter != null && subtitleWriter.metadata(e)) {
          continue;
        } else if (subtitleTarget || _isSubtitle(from)) {
          issue(LyricsConversionIssueCode.droppedMetadata,
              'Target cannot retain source metadata: ' + e.key,
              loss: true, line: e.line, column: e.column);
        } else {
          output.add('[' + e.key + ':' + e.value + ']');
          expected.add(['metadata', e.key, e.value]);
        }
      } else if (e is LyricsLine) {
        if (subtitleWriter != null) {
          subtitleWriter.line(e);
        } else {
          if (e.attributes.isNotEmpty) {
            issue(LyricsConversionIssueCode.droppedCueAttribute,
                'Target has no subtitle cue attributes.',
                loss: true, line: e.line, column: e.column);
          }
          _writeLine(e, output, expected);
        }
      } else {
        issue(
          LyricsConversionIssueCode.unsupportedFormat,
          'Unsupported entry.',
        );
      }
    }
    subtitleWriter?.finish();
    if (hasErrors) return LyricsConversionResult._(null, issues);
    final text = output.join('\n');
    try {
      final check = parseLyrics(
        text,
        format: to,
        strategy: LyricsParseStrategy.recordLocal,
      );
      if (check.diagnostics.isNotEmpty ||
          jsonEncode(_signature(check)) != jsonEncode(expected)) {
        issue(
          LyricsConversionIssueCode.outputMismatch,
          'Target grammar cannot represent the text and timing model as written.',
        );
      }
    } catch (_) {
      issue(
        LyricsConversionIssueCode.outputMismatch,
        'Output could not be validated.',
      );
    }
    return LyricsConversionResult._(hasErrors ? null : text, issues);
  }

  // Catch representational overflow and other bad values before even an
  // identity conversion can return success. Compare raw fields to the model
  // using BigInt so native Duration/int wraparound cannot hide an error.
  void _validateEntries(Iterable<LyricsEntry> entries,
      {required bool checkRaw, bool canonicalizing = false}) {
    BigInt? value(String s) => BigInt.tryParse(s);
    final lrcClock = RegExp(r'^(?:\[|<)(\d+):(\d+)\.(\d+)(?:\]|>)$');
    final msClock = RegExp(r'^(?:\[|<|\()(\d+),(\d+)(?:,(\d+))?(?:\]|>|\))$');
    final scale = BigInt.from(1000);
    final sixty = BigInt.from(60000000);
    final million = BigInt.from(1000000);
    void validate(LyricsTimestamp t, {LyricsTimestamp? line}) {
      final start = t.start?.inMicroseconds;
      final duration = t.duration?.inMicroseconds;
      final offset = t.offset?.inMicroseconds;
      var valid = start != null &&
          start >= 0 &&
          (duration == null || duration >= 0 && start + duration >= start) &&
          (offset == null || offset >= 0);
      final rawClock = lrcClock.firstMatch(t.raw);
      final rawFraction = rawClock?[3];
      if ((from != to || canonicalizing) &&
          rawFraction != null &&
          rawFraction.length > 6 &&
          rawFraction.substring(6).contains(RegExp('[1-9]'))) {
        at(LyricsConversionIssueCode.precisionLoss,
            'Source fractional precision exceeds microseconds.', t,
            loss: true);
      }
      final clock = checkRaw ? rawClock : null;
      if (clock != null) {
        final m = value(clock[1]!);
        final s = value(clock[2]!);
        final f = clock[3]!;
        final fraction = value(f.padRight(6, '0').substring(0, 6));
        valid = valid &&
            m != null &&
            s != null &&
            fraction != null &&
            m * sixty + s * million + fraction == BigInt.from(start!);
      } else {
        final ms = checkRaw ? msClock.firstMatch(t.raw) : null;
        if (ms != null) {
          final first = value(ms[1]!);
          final second = value(ms[2]!);
          final flag = ms[3];
          valid = valid &&
              first != null &&
              second != null &&
              duration != null &&
              second * scale == BigInt.from(duration);
          if (flag != null) {
            valid = valid &&
                offset != null &&
                first * scale == BigInt.from(offset) &&
                t.flag != null &&
                value(flag) == BigInt.from(t.flag!) &&
                line?.start != null &&
                BigInt.from(line!.start!.inMicroseconds) +
                        BigInt.from(offset) ==
                    BigInt.from(start!);
          } else {
            valid = valid && first * scale == BigInt.from(start!);
          }
        }
      }
      if (!checkRaw && offset != null) {
        valid = valid &&
            line?.start != null &&
            start != null &&
            BigInt.from(line!.start!.inMicroseconds) + BigInt.from(offset) ==
                BigInt.from(start);
      }
      if (!valid) {
        at(
          LyricsConversionIssueCode.invalidTiming,
          'Invalid, negative, or overflowing source timing.',
          t,
        );
      }
    }

    for (final l in entries.whereType<LyricsLine>()) {
      if (l.timestamps.isEmpty) {
        issue(
          LyricsConversionIssueCode.invalidTiming,
          'Missing line timestamp.',
          line: l.line,
          column: l.column,
        );
        continue;
      }
      for (final t in l.timestamps) {
        validate(t);
      }
      for (final t in l.subtimestamps) {
        validate(t, line: l.timestamps.first);
      }
    }
  }

  // Positive overlaps in explicit intervals are representable by QRC/KRC,
  // but not by start-only formats. Do not silently infer ends.
  void _checkOverlaps(Iterable<LyricsTimestamp> timestamps) {
    final sorted = timestamps
        .where((t) => t.start != null && t.duration != null)
        .toList()
          ..sort((a, b) => a.start!.compareTo(b.start!));
    int? latestEnd;
    for (final t in sorted) {
      final start = t.start!.inMicroseconds;
      final end = start + t.duration!.inMicroseconds;
      if (latestEnd != null && start < latestEnd && end > start) {
        at(
          LyricsConversionIssueCode.overlappingIntervals,
          'Target cannot encode overlapping explicit intervals.',
          t,
          loss: true,
        );
      }
      if (latestEnd == null || end > latestEnd) latestEnd = end;
    }
  }

  int? _time(LyricsTimestamp t, {Duration? duration, int shift = 0}) {
    final v = (duration ?? t.start)?.inMicroseconds;
    if (v == null || v + shift < 0) {
      at(
        LyricsConversionIssueCode.invalidTiming,
        'Invalid or negative timing.',
        t,
      );
      return null;
    }
    final us = v + shift;
    if (resolution > 1 && us % resolution != 0) {
      at(
        LyricsConversionIssueCode.precisionLoss,
        'Target timestamp precision would truncate this value.',
        t,
        loss: true,
      );
      return us ~/ resolution * resolution;
    }
    return us;
  }

  Duration? _resolveLine(LyricsLine l, LyricsTimestamp t) {
    try {
      return t.duration ?? lineDuration?.call(l, t);
    } catch (_) {
      at(
        LyricsConversionIssueCode.resolverFailure,
        'Line duration resolver failed.',
        t,
      );
      return null;
    }
  }

  Duration? _resolveWord(LyricsLine l, LyricsTimestamp t, LyricsSegment s) {
    try {
      return s.timestamp!.duration ?? wordDuration?.call(l, t, s);
    } catch (_) {
      at(
        LyricsConversionIssueCode.resolverFailure,
        'Word duration resolver failed.',
        s.timestamp!,
      );
      return null;
    }
  }

  void _writeLine(LyricsLine l, List<String> output, List<Object?> expected) {
    if (l.timestamps.isEmpty) {
      issue(
        LyricsConversionIssueCode.invalidTiming,
        'Missing line timestamp.',
        line: l.line,
        column: l.column,
      );
      return;
    }
    final first = l.timestamps.first;
    if (first.start == null) {
      _time(first);
      return;
    }
    final singer = to == LyricsFormat.walaoke ? l.singer : null;
    if (l.singer != null && singer == null) {
      at(
        LyricsConversionIssueCode.droppedSpeaker,
        'Target has no Walaoke speaker field.',
        first,
        loss: true,
      );
    }
    var retainWords = keepsWords;
    final hasWords = l.segments.any((s) => s.timestamp != null);
    if (hasWords && !retainWords) {
      at(
        LyricsConversionIssueCode.droppedWordTiming,
        'Target has no word timing field.',
        first,
        loss: true,
      );
    }
    if (hasWords && retainWords && !_canWriteWordLayout(l.segments)) {
      at(
        LyricsConversionIssueCode.incompatibleWordLayout,
        'Target cannot represent these timed/untimed word boundaries.',
        first,
        loss: true,
      );
      retainWords = false;
    }

    final groups = millisecond ? l.timestamps.map((t) => [t]) : [l.timestamps];
    for (final group in groups) {
      final occurrence = group.first;
      final header = StringBuffer();
      final times = <List<Object?>>[];
      for (final t in group) {
        final start = _time(t);
        if (start == null) return;
        int? duration;
        if (millisecond) {
          final d = _resolveLine(l, t);
          if (d == null) {
            at(
              LyricsConversionIssueCode.missingLineDuration,
              'Target requires a line duration.',
              t,
            );
            return;
          }
          duration = _time(t, duration: d);
          if (duration == null) return;
          header.write(
            '[' +
                (start ~/ 1000).toString() +
                ',' +
                (duration ~/ 1000).toString() +
                ']',
          );
        } else {
          if (t.duration != null) {
            at(
              LyricsConversionIssueCode.droppedLineDuration,
              'Target stores line starts, not durations.',
              t,
              loss: true,
            );
          }
          header.write('[' + _clock(start) + ']');
        }
        times.add([start, duration, null, null]);
      }
      final payload = StringBuffer();
      final segments = <Object?>[];
      if (retainWords && hasWords) {
        final shift = millisecond
            ? occurrence.start!.inMicroseconds - first.start!.inMicroseconds
            : 0;
        for (final s in l.segments) {
          final t = s.timestamp;
          if (t == null) {
            payload.write(s.text);
            if (s.text.isNotEmpty) segments.add([s.text, null]);
            continue;
          }
          final start = _time(t, shift: shift);
          if (start == null) return;
          int? duration, offset, flag;
          if (millisecond) {
            final d = _resolveWord(l, occurrence, s);
            if (d == null) {
              at(
                LyricsConversionIssueCode.missingWordDuration,
                'Target requires a word duration.',
                t,
              );
              return;
            }
            duration = _time(t, duration: d);
            if (duration == null) return;
            final lineStart = times.first[0] as int;
            final lineEnd = lineStart + (times.first[1] as int);
            if (start < lineStart || start + duration > lineEnd) {
              at(
                LyricsConversionIssueCode.invalidTiming,
                'Word interval lies outside its line interval.',
                t,
              );
              return;
            }
            if (to == LyricsFormat.krc) {
              offset = start - lineStart;
              flag = t.flag ?? krcWordFlag;
              if (flag == null) {
                at(
                  LyricsConversionIssueCode.missingKrcFlag,
                  'Supply a KRC word flag explicitly.',
                  t,
                );
                return;
              }
              if (flag < 0) {
                at(
                  LyricsConversionIssueCode.invalidTiming,
                  'KRC flags cannot be negative.',
                  t,
                );
                return;
              }
              payload.write(
                '<' +
                    (offset ~/ 1000).toString() +
                    ',' +
                    (duration ~/ 1000).toString() +
                    ',' +
                    flag.toString() +
                    '>',
              );
              payload.write(s.text);
            } else {
              if (t.flag != null) {
                at(
                  LyricsConversionIssueCode.droppedKrcFlag,
                  'QRC has no KRC flag field.',
                  t,
                  loss: true,
                );
              }
              payload.write(s.text);
              payload.write(
                '(' +
                    (start ~/ 1000).toString() +
                    ',' +
                    (duration ~/ 1000).toString() +
                    ')',
              );
            }
          } else {
            if (t.duration != null) {
              at(
                LyricsConversionIssueCode.droppedWordDuration,
                'Enhanced LRC has word starts, not durations.',
                t,
                loss: true,
              );
            }
            if (t.flag != null) {
              at(
                LyricsConversionIssueCode.droppedKrcFlag,
                'Enhanced LRC has no KRC flag field.',
                t,
                loss: true,
              );
            }
            payload.write('<' + _clock(start) + '>');
            payload.write(s.text);
          }
          segments.add([
            s.text,
            [start, duration, offset, flag],
          ]);
        }
      } else {
        final text = _subtitleTextForTarget(this, l);
        if (text == null) return;
        payload.write(text);
        if (text.isNotEmpty) segments.add([text, null]);
      }
      output.add(header.toString() + (singer ?? '') + payload.toString());
      expected.add(['line', singer, times, segments, <String, String>{}]);
    }
  }

  bool _canWriteWordLayout(List<LyricsSegment> segments) {
    var seenTimed = false, seenUntimed = false;
    for (final s in segments) {
      if (s.timestamp == null && s.text.isEmpty) continue;
      if (s.timestamp == null) {
        if (to != LyricsFormat.qrc && seenTimed) return false;
        seenUntimed = true;
      } else {
        if (to == LyricsFormat.qrc && seenUntimed) return false;
        seenTimed = true;
      }
    }
    return true;
  }

  String _clock(int us) {
    final minutes = us ~/ 60000000;
    final seconds = (us ~/ 1000000) % 60;
    final fraction = (us % 1000000).toString().padLeft(6, '0');
    return minutes.toString().padLeft(2, '0') +
        ':' +
        seconds.toString().padLeft(2, '0') +
        '.' +
        fraction;
  }
}

List<Object?> _signature(LyricsParseResult parsed) {
  List<Object?> stamp(LyricsTimestamp t) => [
        t.start?.inMicroseconds,
        t.duration?.inMicroseconds,
        t.offset?.inMicroseconds,
        t.flag,
      ];
  return [
    for (final e in parsed.entries)
      if (e is LyricsMetadata)
        ['metadata', e.key, e.value]
      else if (e is LyricsLine)
        [
          'line',
          e.singer,
          e.timestamps.map(stamp).toList(),
          [
            for (final s in e.segments)
              if (s.text.isNotEmpty || s.timestamp != null)
                [s.text, s.timestamp == null ? null : stamp(s.timestamp!)],
          ],
          _orderedAttributes(e.attributes),
        ],
  ];
}
