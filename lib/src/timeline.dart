part of 'lyrics.dart';

// The ordinal breaks equal-time ties deterministically even with an unstable sort.
class _Cue<T> {
  final int time;
  final int order;
  final T value;
  final int? end;
  _Cue(this.time, this.order, this.value, [this.end]);
  int compareTo(_Cue<T> other) {
    final byTime = time.compareTo(other.time);
    return byTime != 0 ? byTime : order.compareTo(other.order);
  }
}

int _floor<T>(List<_Cue<T>> cues, int time, [int lo = 0, int? end]) {
  var hi = end ?? cues.length;
  while (lo < hi) {
    final mid = lo + ((hi - lo) >> 1);
    if (cues[mid].time <= time) {
      lo = mid + 1;
    } else {
      hi = mid;
    }
  }
  return lo - 1;
}

// Nearby playback ticks advance in place. Far forward and backward seeks
// never scan an unbounded number of intervening lines or words.
int _advance<T>(List<_Cue<T>> cues, int i, int time) {
  if (i >= 0 && cues[i].time > time) return _floor(cues, time);
  if (i + 8 < cues.length && cues[i + 8].time <= time) {
    var step = 8;
    while (i + step < cues.length && cues[i + step].time <= time) step *= 2;
    final stop = i + step;
    return _floor(
        cues, time, i + (step >> 1), stop < cues.length ? stop : cues.length);
  }
  while (i + 1 < cues.length && cues[i + 1].time <= time) i++;
  return i;
}

// Max-end segment tree on chronological cues. Null end means an open
// interval. Only built for duration-aware timelines; normal LRC has no
// additional indexing cost. A right-first search selects the latest active
// start (and latest source occurrence at equal start) in O(log n).
class _ActiveIndex<T> {
  final List<_Cue<T>> cues;
  final List<int?> _ends;

  _ActiveIndex(this.cues) : _ends = List<int?>.filled(cues.length * 4, null) {
    if (cues.isNotEmpty) _build(1, 0, cues.length - 1);
  }

  int? _build(int node, int lo, int hi) {
    if (lo == hi) {
      // Unknown durations retain the normal timeline convention: until
      // the next cue starts, or forever for the last cue.
      return _ends[node] =
          cues[lo].end ?? (lo + 1 < cues.length ? cues[lo + 1].time : null);
    }
    final mid = lo + ((hi - lo) >> 1);
    final left = _build(node * 2, lo, mid);
    final right = _build(node * 2 + 1, mid + 1, hi);
    return _ends[node] =
        left == null || right == null ? null : (left > right ? left : right);
  }

  int at(int time, [int? floor]) {
    final limit = floor ?? _floor(cues, time);
    if (limit < 0) return -1;
    return _find(1, 0, cues.length - 1, limit, time);
  }

  // Report every active interval in chronological/source order. Max-end
  // pruning avoids scanning cues known to end before the requested position.
  List<int> allAt(int time) {
    final limit = _floor(cues, time);
    if (limit < 0) return const [];
    final result = <int>[];
    void collect(int node, int lo, int hi) {
      final end = _ends[node];
      if (lo > limit || (end != null && end <= time)) return;
      if (lo == hi) {
        result.add(lo);
        return;
      }
      final mid = lo + ((hi - lo) >> 1);
      collect(node * 2, lo, mid);
      collect(node * 2 + 1, mid + 1, hi);
    }

    collect(1, 0, cues.length - 1);
    return result;
  }

  int _find(int node, int lo, int hi, int limit, int time) {
    final end = _ends[node];
    if (lo > limit || (end != null && end <= time)) return -1;
    if (lo == hi) return lo;
    final mid = lo + ((hi - lo) >> 1);
    final right = _find(node * 2 + 1, mid + 1, hi, limit, time);
    return right >= 0 ? right : _find(node * 2, lo, mid, limit, time);
  }
}

class _IndexedLine {
  final LyricsLine line;
  final int firstStart;
  final List<_Cue<LyricsSegment>> words;
  final String? effectiveSinger;
  _IndexedLine(this.line, this.firstStart, this.words, this.effectiveSinger);
}

// Only line cues carry the original timestamp. Word cues remain lightweight.
class _LineCue extends _Cue<_IndexedLine> {
  final LyricsTimestamp timestamp;
  _LineCue(this.timestamp, int order, _IndexedLine value)
      : super(timestamp.start!.inMicroseconds, order, value,
            timestamp.end?.inMicroseconds);
}

/// A single chronological occurrence of a source [LyricsLine].
///
/// A line with repeated leading timestamps produces one occurrence for each
/// valid timestamp, including equal-time duplicates.
class LyricsOccurrence {
  final _LineCue _cue;
  LyricsOccurrence._(this._cue);

  /// The original source line, which may have multiple leading timestamps.
  LyricsLine get line => _cue.value.line;

  /// The exact leading timestamp for this occurrence.
  LyricsTimestamp get timestamp => _cue.timestamp;
  Duration get start => timestamp.start!;
  Duration? get duration => timestamp.duration;
  Duration? get end => timestamp.end;

  /// Explicit or inherited Walaoke singer (M:, F:, D:), if enabled.
  /// The original [line.singer] remains unchanged and may be null.
  String? get effectiveSinger => _cue.value.effectiveSinger;

  /// Unique zero-based occurrence ordinal in original source traversal order.
  /// Equal timestamps therefore remain separately identifiable.
  int get sourceOrder => _cue.order;

  /// Produces a line with only this occurrence's leading timestamp.
  /// Word clocks are shifted by the difference from the first valid source
  /// line clock, exactly as the playback word index does. Original source
  /// coordinates and raw token spellings remain intact. The source is
  /// immutable and unchanged. Expansion takes O(W) for W source segments;
  /// the ordinary occurrence window does not perform this work.
  LyricsLine toLine() {
    final source = line;
    if (source.timestamps.length == 1) return source;
    final shift = Duration(microseconds: _cue.time - _cue.value.firstStart);
    final segments = shift == Duration.zero
        ? source.segments
        : source.segments.map((segment) {
            final stamp = segment.timestamp;
            return stamp?.start == null
                ? segment
                : LyricsSegment._(
                    segment.text, LyricsTimestamp._shifted(stamp!, shift));
          });
    return LyricsLine._occurrence(source, timestamp, segments);
  }
}

LyricsSegment? _word(List<_Cue<LyricsSegment>> words, int i) =>
    i < 0 || words[i].value.text.isEmpty ? null : words[i].value;

/// Reusable timestamp index. Raw media positions are used by default. An
/// explicitly requested LRC offset changes lookup only, never source clocks.
/// Before the first cue lookup returns null; after
/// the last it retains the last line unless duration awareness was enabled
/// when creating the index. Equal times prefer later source order. In timed
/// subtitle mode a cue is active until (but not including) its end, and an
/// earlier overlapping cue can become active again after a later one ends.
class LyricsTimeline {
  final List<_LineCue> _cues;
  final _ActiveIndex<_IndexedLine>? _active;

  /// Positive LRC offset displays cues sooner; negative displays them later.
  final Duration offset;
  LyricsTimeline._(this._cues, this._active, this.offset);

  /// Normal/enhanced LRC uses the lightweight scanner. Other formats use
  /// the generated parser. Explicit cue ends are respected by default for
  /// subtitle formats; callers may override this choice.
  ///
  /// Set [applyMetadataOffset] to honor the last valid LRC offset tag in
  /// source order. An explicit [offset] overrides that tag, even zero.
  /// Walaoke inherits the most recent explicit singer in source order
  /// (initial M:) by default; disable with [inheritWalaokeSinger].
  factory LyricsTimeline.fromSource(String source,
      {LyricsFormat format = LyricsFormat.enhanced,
      bool? respectDurations,
      bool applyMetadataOffset = false,
      Duration? offset,
      bool? inheritWalaokeSinger}) {
    final isLrc =
        format == LyricsFormat.normal || format == LyricsFormat.enhanced;
    final isSubtitle = format == LyricsFormat.srt ||
        format == LyricsFormat.ass ||
        format == LyricsFormat.webvtt;
    final parsed = isLrc ? null : parseLyrics(source, format: format);
    final lines =
        isLrc ? LyricsScanner(source, format: format).lines : parsed!.lines;
    var resolvedOffset = offset ?? Duration.zero;
    if (offset == null &&
        applyMetadataOffset &&
        (isLrc || format == LyricsFormat.walaoke)) {
      final metadata = parsed?.metadata ??
          parseLyrics(source,
                  format: format, scope: LyricsParseScope.metadataOnly)
              .metadata;
      for (final tag in metadata) {
        if (tag.key.toLowerCase() != 'offset') continue;
        // Share the typed metadata view's portable, exact duration parser.
        // Unlike the typed view's last-value getter, invalid duplicates do not
        // override a usable playback offset.
        final candidate = _parseMetadataOffset(tag.value);
        if (candidate != null) resolvedOffset = candidate;
      }
    }
    return LyricsTimeline.fromLines(lines,
        respectDurations: respectDurations ?? isSubtitle,
        offset: resolvedOffset,
        inheritWalaokeSinger:
            inheritWalaokeSinger ?? format == LyricsFormat.walaoke);
  }

  /// Indexes each repeated line occurrence. Word timings are relative to its
  /// first valid line clock, so the same words highlight again on later repeats.
  factory LyricsTimeline.fromLines(Iterable<LyricsLine> lines,
      {bool respectDurations = false,
      Duration offset = Duration.zero,
      bool inheritWalaokeSinger = false}) {
    final cues = <_LineCue>[];
    var singer = 'M:';
    for (final line in lines) {
      // Resolve before sorting or expanding repeated timestamps. Marker-less
      // lines retain their source-order singer, even after chronological seeks.
      if (line.singer != null) singer = line.singer!;
      final effectiveSinger = inheritWalaokeSinger ? singer : line.singer;
      _IndexedLine? indexed;
      for (final stamp in line.timestamps) {
        final instant = stamp.start;
        if (instant == null) continue;
        final us = instant.inMicroseconds;
        if (indexed == null) {
          final words = <_Cue<LyricsSegment>>[];
          for (final segment in line.segments) {
            final start = segment.timestamp?.start;
            if (start != null) {
              words.add(_Cue(start.inMicroseconds - us, words.length, segment));
            }
          }
          words.sort((a, b) => a.compareTo(b));
          indexed = _IndexedLine(line, us, words, effectiveSinger);
        }
        cues.add(_LineCue(stamp, cues.length, indexed));
      }
    }
    cues.sort((a, b) => a.compareTo(b));
    return LyricsTimeline._(
        cues, respectDurations ? _ActiveIndex(cues) : null, offset);
  }

  /// Number of valid line occurrences, not the number of unique texts.
  int get length => _cues.length;

  int _indexAt(int time) => _active?.at(time) ?? _floor(_cues, time);

  int _lookupTime(Duration position) =>
      position.inMicroseconds + offset.inMicroseconds;

  List<LyricsOccurrence> _activeOccurrencesAt(int us) {
    final active = _active;
    if (active != null) {
      return List.unmodifiable(
          active.allAt(us).map((index) => LyricsOccurrence._(_cues[index])));
    }
    final last = _floor(_cues, us);
    if (last < 0) return const [];
    // Binary-search the first equal start: translations and repeated cues
    // remain distinct without walking earlier unrelated cues.
    final start = _cues[last].time;
    var lo = 0, hi = last;
    while (lo < hi) {
      final mid = lo + ((hi - lo) >> 1);
      if (_cues[mid].time < start) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    return List.unmodifiable(Iterable.generate(
        last - lo + 1, (index) => LyricsOccurrence._(_cues[lo + index])));
  }

  /// Every active occurrence in chronological/source order. For ordinary
  /// LRC this includes all cues at the latest start (O(log n + k)); for
  /// duration-aware subtitles it includes all overlapping active intervals.
  /// The list is immutable and [at] still selects the latest single cue.
  List<LyricsOccurrence> activeOccurrencesAt(Duration position) =>
      _activeOccurrencesAt(_lookupTime(position));

  /// Source lines for all active occurrences, without expanding repeat clocks.
  List<LyricsLine> activeLinesAt(Duration position) => List.unmodifiable(
      activeOccurrencesAt(position).map((occurrence) => occurrence.line));

  /// Effective Walaoke singer for the current single occurrence, if present.
  String? effectiveSingerAt(Duration position) =>
      occurrenceAt(position)?.effectiveSinger;

  LyricsLine? at(Duration position) {
    final i = _indexAt(_lookupTime(position));
    return i < 0 ? null : _cues[i].value.line;
  }

  /// The active occurrence, including the exact leading timestamp, or null.
  LyricsOccurrence? occurrenceAt(Duration position) {
    final i = _indexAt(_lookupTime(position));
    return i < 0 ? null : LyricsOccurrence._(_cues[i]);
  }

  /// Null before an explicit word clock or after an empty terminal marker.
  LyricsSegment? wordAt(Duration position) {
    final us = _lookupTime(position);
    final i = _indexAt(us);
    if (i < 0) return null;
    final cue = _cues[i];
    final words = cue.value.words;
    return _word(words, _floor(words, us - cue.time));
  }

  LyricsCursor cursor() => LyricsCursor._(this);
}

/// Independent playback state over an immutable [LyricsTimeline].
class LyricsCursor {
  final LyricsTimeline _timeline;
  int _lineIndex = -1, _wordIndex = -1;
  // Inactive playback has a split between previous and upcoming cues.
  // Null also covers a cursor that has never been updated.
  int? _gapBoundary;
  int? _lastLookupTime;
  LyricsCursor._(this._timeline);

  LyricsLine? get line =>
      _lineIndex < 0 ? null : _timeline._cues[_lineIndex].value.line;

  /// The active occurrence, including its exact timestamp and source ordinal.
  LyricsOccurrence? get occurrence =>
      _lineIndex < 0 ? null : LyricsOccurrence._(_timeline._cues[_lineIndex]);

  /// All active occurrences at the most recent update, or empty before update.
  List<LyricsOccurrence> get activeOccurrences {
    final time = _lastLookupTime;
    return time == null ? const [] : _timeline._activeOccurrencesAt(time);
  }

  String? get effectiveSinger => occurrence?.effectiveSinger;

  LyricsSegment? get word => _lineIndex < 0
      ? null
      : _word(_timeline._cues[_lineIndex].value.words, _wordIndex);

  /// Returns up to [before] occurrences before the current line, the current
  /// occurrence, and up to [after] after it, in chronological order.
  ///
  /// Call [update] first. Before that, the window is empty. If no cue is
  /// active (before the first start or in a duration-aware gap), there is no
  /// center: previous and upcoming cues come from either side of the current
  /// position. Counts are clipped at the beginning and end of the timeline.
  /// Repeated line timestamps remain separate occurrences. The returned
  /// list is immutable; reading it does not change [line] or [word].
  /// Negative counts are rejected. Work and allocation are O(k) for k
  /// returned occurrences, without searching or traversing the timeline.
  List<LyricsLine> window({int before = 5, int after = 5}) =>
      _window(before, after, (cue) => cue.value.line);

  /// Same boundaries as [window], but exposes each occurrence's actual
  /// timestamp and source ordinal without duplicating the source line.
  /// Call [LyricsOccurrence.toLine] only when a single-stamp line is needed.
  List<LyricsOccurrence> windowOccurrences({int before = 5, int after = 5}) =>
      _window(before, after, (cue) => LyricsOccurrence._(cue));

  List<T> _window<T>(int before, int after, T Function(_LineCue) select) {
    if (before < 0) {
      throw RangeError.value(before, 'before', 'Must be non-negative');
    }
    if (after < 0) {
      throw RangeError.value(after, 'after', 'Must be non-negative');
    }
    final cues = _timeline._cues;
    final int centerStart;
    final int centerEnd;
    if (_lineIndex >= 0) {
      centerStart = _lineIndex;
      centerEnd = _lineIndex + 1;
    } else {
      final boundary = _gapBoundary;
      if (boundary == null) return List<T>.unmodifiable(<T>[]);
      centerStart = boundary;
      centerEnd = boundary;
    }
    // Clamp counts before adding or subtracting, including very large counts.
    final lo = centerStart - (before < centerStart ? before : centerStart);
    final remaining = cues.length - centerEnd;
    final hi = centerEnd + (after < remaining ? after : remaining);
    return List<T>.unmodifiable(
        Iterable<T>.generate(hi - lo, (i) => select(cues[lo + i])));
  }

  /// Returns the current line and updates [word] in the same lookup.
  LyricsLine? update(Duration position) {
    final us = _timeline._lookupTime(position);
    _lastLookupTime = us;
    final cues = _timeline._cues;
    final active = _timeline._active;
    final int next;
    if (active == null) {
      next = _advance(cues, _lineIndex, us);
      _gapBoundary = next < 0 ? 0 : null;
    } else {
      // Share the chronological floor with the interval lookup so a window
      // in a gap needs no extra binary search.
      final floor = _floor(cues, us);
      next = active.at(us, floor);
      _gapBoundary = next < 0 ? floor + 1 : null;
    }
    if (next != _lineIndex) _wordIndex = -1;
    _lineIndex = next;
    if (next >= 0) {
      final cue = cues[next];
      _wordIndex = _advance(cue.value.words, _wordIndex, us - cue.time);
    }
    return line;
  }
}
