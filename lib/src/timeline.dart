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

  int at(int time) {
    final limit = _floor(cues, time);
    if (limit < 0) return -1;
    return _find(1, 0, cues.length - 1, limit, time);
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
  final List<_Cue<LyricsSegment>> words;
  _IndexedLine(this.line, this.words);
}

LyricsSegment? _word(List<_Cue<LyricsSegment>> words, int i) =>
    i < 0 || words[i].value.text.isEmpty ? null : words[i].value;

/// Reusable timestamp index. Times are raw media positions; no metadata offset
/// is automatically applied. Before the first cue lookup returns null; after
/// the last it retains the last line unless duration awareness was enabled
/// when creating the index. Equal times prefer later source order. In timed
/// subtitle mode a cue is active until (but not including) its end, and an
/// earlier overlapping cue can become active again after a later one ends.
class LyricsTimeline {
  final List<_Cue<_IndexedLine>> _cues;
  final _ActiveIndex<_IndexedLine>? _active;
  LyricsTimeline._(this._cues, this._active);

  /// Normal/enhanced LRC uses the lightweight scanner. Other formats use
  /// the generated parser. Explicit cue ends are respected by default for
  /// subtitle formats; callers may override this choice.
  factory LyricsTimeline.fromSource(String source,
      {LyricsFormat format = LyricsFormat.enhanced, bool? respectDurations}) {
    final isLrc =
        format == LyricsFormat.normal || format == LyricsFormat.enhanced;
    final isSubtitle = format == LyricsFormat.srt ||
        format == LyricsFormat.ass ||
        format == LyricsFormat.webvtt;
    final lines = isLrc
        ? LyricsScanner(source, format: format).lines
        : parseLyrics(source, format: format).lines;
    return LyricsTimeline.fromLines(lines,
        respectDurations: respectDurations ?? isSubtitle);
  }

  /// Indexes each repeated line occurrence. Word timings are relative to its
  /// first valid line clock, so the same words highlight again on later repeats.
  factory LyricsTimeline.fromLines(Iterable<LyricsLine> lines,
      {bool respectDurations = false}) {
    final cues = <_Cue<_IndexedLine>>[];
    for (final line in lines) {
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
          indexed = _IndexedLine(line, words);
        }
        final duration = stamp.duration;
        final end = duration == null ? null : us + duration.inMicroseconds;
        cues.add(_Cue(us, cues.length, indexed, end));
      }
    }
    cues.sort((a, b) => a.compareTo(b));
    return LyricsTimeline._(cues, respectDurations ? _ActiveIndex(cues) : null);
  }

  /// Number of valid line occurrences, not the number of unique texts.
  int get length => _cues.length;

  int _indexAt(int time) => _active?.at(time) ?? _floor(_cues, time);

  LyricsLine? at(Duration position) {
    final i = _indexAt(position.inMicroseconds);
    return i < 0 ? null : _cues[i].value.line;
  }

  /// Null before an explicit word clock or after an empty terminal marker.
  LyricsSegment? wordAt(Duration position) {
    final us = position.inMicroseconds;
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
  LyricsCursor._(this._timeline);

  LyricsLine? get line =>
      _lineIndex < 0 ? null : _timeline._cues[_lineIndex].value.line;
  LyricsSegment? get word => _lineIndex < 0
      ? null
      : _word(_timeline._cues[_lineIndex].value.words, _wordIndex);

  /// Returns the current line and updates [word] in the same lookup.
  LyricsLine? update(Duration position) {
    final us = position.inMicroseconds;
    final cues = _timeline._cues;
    final next = _timeline._active == null
        ? _advance(cues, _lineIndex, us)
        : _timeline._indexAt(us);
    if (next != _lineIndex) _wordIndex = -1;
    _lineIndex = next;
    if (next >= 0) {
      final cue = cues[next];
      _wordIndex = _advance(cue.value.words, _wordIndex, us - cue.time);
    }
    return line;
  }
}
