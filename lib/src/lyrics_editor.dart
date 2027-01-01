import 'conversion.dart';
import 'lyrics.dart';

/// Thrown when a recovered or syntactically invalid source is opened for editing.
/// A raw-text editor can be used to repair it before model-based editing.
class LyricsDocumentException implements Exception {
  final List<Diagnostic> diagnostics;
  LyricsDocumentException(Iterable<Diagnostic> diagnostics)
      : diagnostics = List.unmodifiable(diagnostics);
  @override
  String toString() =>
      'Cannot edit an invalid lyrics document: ' +
      diagnostics.map((d) => d.toString()).join('; ');
}

/// Immutable, ordered snapshot of typed lyric records.
///
/// [format] identifies source text and metadata semantics. Newly created
/// documents default to enhanced LRC semantics but may contain explicit cue and
/// word durations for serialization to other formats. The model is canonical:
/// comments/whitespace outside represented records are not a raw round trip.
class LyricsDocument {
  final LyricsFormat format;
  final List<LyricsEntry> entries;

  LyricsDocument(
      {this.format = LyricsFormat.enhanced,
      Iterable<LyricsEntry> entries = const []})
      : entries = List.unmodifiable(entries);

  factory LyricsDocument.fromParsed(LyricsParseResult result) {
    if (result.diagnostics.isNotEmpty) {
      throw LyricsDocumentException(result.diagnostics);
    }
    if (result.format == LyricsFormat.qrc &&
        result.tree.text.contains('<QrcInfos')) {
      throw LyricsDocumentException(const [
        Diagnostic('unsupportedMarkup', 1, 0,
            'Wrapped QRC contains envelope data outside the editable model. Use the raw-source editor.')
      ]);
    }
    final issues = validateLyricsEntries(result.entries,
        format: result.format, checkOriginalTimestamps: true);
    if (issues.isNotEmpty) {
      throw LyricsDocumentException(issues.map((i) => Diagnostic(
          i.code.toString().split('.').last,
          i.line ?? 1,
          i.column ?? 0,
          i.message)));
    }
    return LyricsDocument(format: result.format, entries: result.entries);
  }

  factory LyricsDocument.fromSource(String source,
          {required LyricsFormat format,
          LyricsParseStrategy strategy = LyricsParseStrategy.recordLocal}) =>
      LyricsDocument.fromParsed(
          parseLyrics(source, format: format, strategy: strategy));

  Iterable<LyricsMetadata> get metadata => entries.whereType<LyricsMetadata>();
  LyricsMetadataView get metadataView => LyricsMetadataView(metadata);
  Iterable<LyricsLine> get cues => entries.whereType<LyricsLine>();

  LyricsDocumentEditor edit() => LyricsDocumentEditor.fromDocument(this);

  /// Linearizes every repeated leading timestamp without changing source
  /// entry order. Enhanced word starts move by the same relative offset as
  /// their line occurrence, retaining durations, flags and terminal markers.
  /// Metadata and unaffected cues are unchanged. Use the returned snapshot
  /// for one-timestamp-per-line output; no timing is inferred.
  LyricsDocument expandedOccurrences() {
    final expanded = <LyricsEntry>[];
    for (final entry in entries) {
      if (entry is! LyricsLine || entry.timestamps.length < 2) {
        expanded.add(entry);
        continue;
      }
      final first = entry.timestamps.first.start;
      if (first == null || first.isNegative) {
        throw LyricsDocumentException([
          Diagnostic('invalidTiming', entry.line, entry.column,
              'Cannot expand a cue with an invalid first timestamp.')
        ]);
      }
      for (final stamp in entry.timestamps) {
        final start = stamp.start;
        if (start == null || start.isNegative) {
          throw LyricsDocumentException([
            Diagnostic('invalidTiming', stamp.line, stamp.column,
                'Cannot expand an invalid occurrence timestamp.')
          ]);
        }
        final delta = start - first;
        final segments = <LyricsSegment>[];
        for (final segment in entry.segments) {
          final t = segment.timestamp;
          if (t == null || delta == Duration.zero) {
            segments.add(segment);
            continue;
          }
          if (t.start == null ||
              t.start!.isNegative ||
              _excessLrcFraction.hasMatch(t.raw)) {
            throw LyricsDocumentException([
              Diagnostic('invalidTiming', t.line, t.column,
                  'Cannot shift an invalid or overprecise raw word clock.')
            ]);
          }
          try {
            segments.add(LyricsSegment.create(segment.text,
                timestamp: _shiftTime(t, delta)));
          } on RangeError {
            throw LyricsDocumentException([
              Diagnostic('invalidTiming', t.line, t.column,
                  'Expanded word timestamp would be negative or overflow.')
            ]);
          }
        }
        expanded.add(LyricsLine.create(
            timestamps: [stamp],
            segments: segments,
            singer: entry.singer,
            attributes: entry.attributes,
            line: entry.line,
            column: entry.column));
      }
    }
    return LyricsDocument(format: format, entries: expanded);
  }

  /// Serializes via the strict converter. No missing end, word duration,
  /// speaker or KRC word flag is inferred. Losses require explicit permission.
  /// Adjacent identical eligible LRC cues can optionally share a repeated line
  /// header; no grouping crosses metadata or other intervening cues.
  LyricsConversionResult serialize(
      {LyricsFormat? to,
      LyricsLossPolicy lossPolicy = LyricsLossPolicy.reject,
      LyricsDurationResolver? lineDuration,
      LyricsWordDurationResolver? wordDuration,
      int? krcWordFlag,
      bool collapseRepeatedLrc = false}) {
    final target = to ?? format;
    final entriesToWrite = collapseRepeatedLrc &&
            (target == LyricsFormat.normal ||
                target == LyricsFormat.enhanced ||
                target == LyricsFormat.walaoke)
        ? _collapseAdjacentLrc(entries)
        : entries;
    return serializeLyricsEntries(entriesToWrite,
        from: format,
        to: target,
        lossPolicy: lossPolicy,
        lineDuration: lineDuration,
        wordDuration: wordDuration,
        krcWordFlag: krcWordFlag);
  }
}

/// Mutable, explicitly ordered builder/editor. Its immutable snapshots never
/// change when the editor is subsequently mutated. Cue and metadata indices
/// refer to their own filtered record order (not raw source line numbers).
class LyricsDocumentEditor {
  final LyricsFormat format;
  final List<LyricsEntry> _entries;

  LyricsDocumentEditor({this.format = LyricsFormat.enhanced}) : _entries = [];

  LyricsDocumentEditor.fromDocument(LyricsDocument document)
      : format = document.format,
        _entries = List.of(document.entries);

  factory LyricsDocumentEditor.fromParsed(LyricsParseResult result) =>
      LyricsDocumentEditor.fromDocument(LyricsDocument.fromParsed(result));

  factory LyricsDocumentEditor.fromSource(String source,
          {required LyricsFormat format,
          LyricsParseStrategy strategy = LyricsParseStrategy.recordLocal}) =>
      LyricsDocumentEditor.fromDocument(LyricsDocument.fromSource(source,
          format: format, strategy: strategy));

  LyricsDocument snapshot() =>
      LyricsDocument(format: format, entries: _entries);
  List<LyricsEntry> get entries => List.unmodifiable(_entries);
  List<LyricsMetadata> get metadata =>
      List.unmodifiable(_entries.whereType<LyricsMetadata>());
  LyricsMetadataView get metadataView => LyricsMetadataView(metadata);
  List<LyricsLine> get cues =>
      List.unmodifiable(_entries.whereType<LyricsLine>());

  /// Appends an entry at its exact logical position; useful for mixed metadata.
  void appendEntry(LyricsEntry entry) => _entries.add(entry);

  /// Inserts before the entry at an absolute record index.
  void insertEntry(int index, LyricsEntry entry) =>
      _entries.insert(index, entry);

  LyricsEntry replaceEntry(int index, LyricsEntry entry) {
    final previous = _entries[index];
    _entries[index] = entry;
    return previous;
  }

  LyricsEntry removeEntryAt(int index) => _entries.removeAt(index);

  void addMetadata(String key, String value) =>
      insertMetadata(metadata.length, key, value);

  void insertMetadata(int index, String key, String value) {
    final absolute = _insertionIndex<LyricsMetadata>(index, emptyAtStart: true);
    _entries.insert(absolute, LyricsMetadata.create(key, value));
  }

  /// Replaces the first exact-key record, retaining any other duplicate tags.
  /// Inserts into the metadata group if no matching key exists.
  void upsertMetadata(String key, String value) {
    for (var i = 0; i < _entries.length; i++) {
      final old = _entries[i];
      if (old is LyricsMetadata && old.key == key) {
        _entries[i] = LyricsMetadata.create(key, value,
            line: old.line, column: old.column);
        return;
      }
    }
    addMetadata(key, value);
  }

  LyricsMetadata replaceMetadata(int index, String key, String value) {
    final absolute = _absoluteIndex<LyricsMetadata>(index);
    final old = _entries[absolute] as LyricsMetadata;
    _entries[absolute] =
        LyricsMetadata.create(key, value, line: old.line, column: old.column);
    return old;
  }

  LyricsMetadata removeMetadataAt(int index) =>
      _entries.removeAt(_absoluteIndex<LyricsMetadata>(index))
          as LyricsMetadata;

  /// Removes all exact-key tags; returns how many records were removed.
  int removeMetadata(String key) {
    final before = _entries.length;
    _entries.removeWhere((e) => e is LyricsMetadata && e.key == key);
    return before - _entries.length;
  }

  void addCue(LyricsLine cue) => insertCue(cues.length, cue);
  void insertCue(int index, LyricsLine cue) =>
      _entries.insert(_insertionIndex<LyricsLine>(index), cue);
  LyricsLine replaceCue(int index, LyricsLine cue) {
    final absolute = _absoluteIndex<LyricsLine>(index);
    final old = _entries[absolute] as LyricsLine;
    _entries[absolute] = cue;
    return old;
  }

  LyricsLine removeCueAt(int index) =>
      _entries.removeAt(_absoluteIndex<LyricsLine>(index)) as LyricsLine;

  /// Updates only specified cue fields. Replacement clocks are absolute and
  /// do not implicitly move word clocks; use [shiftCueBy] for that purpose.
  LyricsLine updateCue(int index,
      {Iterable<LyricsTimestamp>? timestamps,
      Iterable<LyricsSegment>? segments,
      Map<String, String>? attributes,
      String? singer,
      bool clearSinger = false}) {
    final old = cues[index];
    return replaceCue(
        index,
        LyricsLine.create(
            timestamps: timestamps ?? old.timestamps,
            segments: segments ?? old.segments,
            singer: clearSinger ? null : singer ?? old.singer,
            attributes: attributes ?? old.attributes,
            line: old.line,
            column: old.column));
  }

  /// Replaces the plain text of an untimed-word cue. Timed words must be
  /// supplied explicitly via [updateCue] so their clocks are never dropped
  /// implicitly.
  LyricsLine replaceCueText(int index, String text) {
    if (cues[index].subtimestamps.isNotEmpty) {
      throw StateError('Timed words require explicit replacement segments.');
    }
    return updateCue(index,
        segments: text.isEmpty ? const [] : [LyricsSegment.create(text)]);
  }

  /// Shifts only one cue and its absolute word clocks; leaves other records,
  /// cue/word durations and relative offsets unchanged.
  void shiftCueBy(int index, Duration delta) {
    final old = cues[index];
    replaceCue(index, _transformCue(old, (t) => _shiftTime(t, delta)));
  }

  /// Convenience for adding a cue with plain or explicitly timed segments.
  void addLine(
          {required Duration start,
          Duration? duration,
          String? text,
          Iterable<LyricsSegment>? segments,
          String? singer,
          Map<String, String> attributes = const {}}) =>
      addCue(LyricsLine.cue(
          start: start,
          duration: duration,
          text: text,
          segments: segments,
          singer: singer,
          attributes: attributes));

  /// Shifts absolute starts (cue and word clocks) without changing intervals,
  /// relative offsets, flags or metadata such as the global offset tag.
  /// A negative clock or arithmetic overflow rejects the entire operation.
  void shiftBy(Duration delta) {
    _transform((t) => _shiftTime(t, delta));
  }

  /// Scales absolute clocks, durations and relative offsets. Values are
  /// rounded to the nearest microsecond; reject nonfinite/nonpositive scales.
  /// A failed transform leaves all entries untouched.
  void scaleBy(double factor) {
    if (!factor.isFinite || factor <= 0) {
      throw ArgumentError.value(
          factor, 'factor', 'Must be finite and positive');
    }
    Duration? scale(Duration? d) {
      if (d == null) return null;
      final scaled = d.inMicroseconds * factor;
      // A double cannot represent every large integer precisely. Reject
      // outside JavaScript's exact integer range for consistent results.
      if (!scaled.isFinite || scaled < 0 || scaled > 9007199254740991) {
        throw RangeError('Scaled timing outside exact microsecond range');
      }
      return Duration(microseconds: scaled.round());
    }

    _transform((t) => _copyTime(t,
        start: scale(t.start),
        duration: scale(t.duration),
        offset: scale(t.offset)));
  }

  LyricsConversionResult serialize(
          {LyricsFormat? to,
          LyricsLossPolicy lossPolicy = LyricsLossPolicy.reject,
          LyricsDurationResolver? lineDuration,
          LyricsWordDurationResolver? wordDuration,
          int? krcWordFlag,
          bool collapseRepeatedLrc = false}) =>
      snapshot().serialize(
          to: to,
          lossPolicy: lossPolicy,
          lineDuration: lineDuration,
          wordDuration: wordDuration,
          krcWordFlag: krcWordFlag,
          collapseRepeatedLrc: collapseRepeatedLrc);

  int _absoluteIndex<T extends LyricsEntry>(int index) {
    if (index < 0) throw RangeError.index(index, _entries);
    var seen = 0;
    for (var i = 0; i < _entries.length; i++) {
      if (_entries[i] is T && seen++ == index) return i;
    }
    throw RangeError.index(index, _entries.whereType<T>().toList());
  }

  int _insertionIndex<T extends LyricsEntry>(int index,
      {bool emptyAtStart = false}) {
    if (index < 0) throw RangeError.index(index, _entries);
    var seen = 0;
    int? last;
    for (var i = 0; i < _entries.length; i++) {
      if (_entries[i] is T) {
        if (seen++ == index) return i;
        last = i;
      }
    }
    if (index != seen)
      throw RangeError.index(index, _entries.whereType<T>().toList());
    return last != null
        ? last + 1
        : emptyAtStart
            ? 0
            : _entries.length;
  }

  void _transform(LyricsTimestamp Function(LyricsTimestamp) transform) {
    final changed = <LyricsEntry>[
      for (final e in _entries)
        if (e is LyricsLine) _transformCue(e, transform) else e
    ];
    _entries
      ..clear()
      ..addAll(changed);
  }
}

LyricsLine _transformCue(
        LyricsLine cue, LyricsTimestamp Function(LyricsTimestamp) transform) =>
    LyricsLine.create(
        timestamps: cue.timestamps.map(transform),
        segments: cue.segments.map((s) => LyricsSegment.create(s.text,
            timestamp: s.timestamp == null ? null : transform(s.timestamp!))),
        singer: cue.singer,
        attributes: cue.attributes,
        line: cue.line,
        column: cue.column);

LyricsTimestamp _shiftTime(LyricsTimestamp t, Duration delta) => _copyTime(t,
    start: t.start == null
        ? null
        : _checkedDuration(BigInt.from(t.start!.inMicroseconds) +
            BigInt.from(delta.inMicroseconds)),
    duration: t.duration,
    offset: t.offset);

LyricsTimestamp _copyTime(LyricsTimestamp source,
        {Duration? start, Duration? duration, Duration? offset}) =>
    LyricsTimestamp.create(
        start: start,
        duration: duration,
        offset: offset,
        flag: source.flag,
        line: source.line,
        column: source.column);

Duration _checkedDuration(BigInt us) {
  if (us < BigInt.zero || us > BigInt.parse('9223372036854775807')) {
    throw RangeError('Timing outside nonnegative native microsecond range');
  }
  return Duration(microseconds: us.toInt());
}

final _excessLrcFraction = RegExp(r'\.\d{6}\d*[1-9]\d*[>\]]$');

List<LyricsEntry> _collapseAdjacentLrc(Iterable<LyricsEntry> entries) {
  final result = <LyricsEntry>[];
  for (final entry in entries) {
    final previous = result.isEmpty ? null : result.last;
    if (previous is LyricsLine &&
        entry is LyricsLine &&
        _sameRelativeLrc(previous, entry)) {
      result[result.length - 1] = LyricsLine.create(
          timestamps: [...previous.timestamps, ...entry.timestamps],
          segments: previous.segments,
          singer: previous.singer,
          line: previous.line,
          column: previous.column);
    } else {
      result.add(entry);
    }
  }
  return result;
}

bool _sameRelativeLrc(LyricsLine a, LyricsLine b) {
  if (a.singer != b.singer ||
      a.attributes.isNotEmpty ||
      b.attributes.isNotEmpty ||
      a.timestamps.isEmpty ||
      b.timestamps.isEmpty ||
      a.timestamps.any((t) =>
          t.start == null ||
          t.duration != null ||
          t.offset != null ||
          t.flag != null) ||
      b.timestamps.any((t) =>
          t.start == null ||
          t.duration != null ||
          t.offset != null ||
          t.flag != null) ||
      a.segments.length != b.segments.length) return false;
  // Do not collapse a second raw marker that contains precision beyond the
  // typed model; the conversion writer must still report that loss.
  if ([...a.subtimestamps, ...b.subtimestamps]
      .any((t) => _excessLrcFraction.hasMatch(t.raw))) return false;
  final aStart = a.timestamps.first.start!;
  final bStart = b.timestamps.first.start!;
  for (var i = 0; i < a.segments.length; i++) {
    final x = a.segments[i], y = b.segments[i];
    final m = x.timestamp, n = y.timestamp;
    if (x.text != y.text || (m == null) != (n == null)) return false;
    if (m == null || n == null) continue;
    if (m.start == null ||
        n.start == null ||
        m.duration != null ||
        n.duration != null ||
        m.offset != null ||
        n.offset != null ||
        m.flag != null ||
        n.flag != null ||
        m.start! - aStart != n.start! - bStart) return false;
  }
  return true;
}
