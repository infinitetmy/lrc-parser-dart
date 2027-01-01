part of 'lyrics.dart';

// The ordinal breaks equal-time ties deterministically even with an unstable sort.
class _Cue<T> {
  final int time;
  final int order;
  final T value;
  _Cue(this.time, this.order, this.value);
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

class _IndexedLine {
  final LyricsLine line;
  final List<_Cue<LyricsSegment>> words;
  _IndexedLine(this.line, this.words);
}

LyricsSegment? _word(List<_Cue<LyricsSegment>> words, int i) =>
    i < 0 || words[i].value.text.isEmpty ? null : words[i].value;

/// Reusable timestamp index. Times are raw media positions; no metadata offset
/// is automatically applied. Before the first cue lookup returns null; after
/// the last it retains the last line. Equal times prefer later source order.
class LyricsTimeline {
  final List<_Cue<_IndexedLine>> _cues;
  LyricsTimeline._(this._cues);

  factory LyricsTimeline.fromSource(String source,
          {LyricsFormat format = LyricsFormat.enhanced}) =>
      LyricsTimeline.fromLines(LyricsScanner(source, format: format).lines);

  /// Indexes each repeated line occurrence. Word timings are relative to its
  /// first valid line clock, so the same words highlight again on later repeats.
  factory LyricsTimeline.fromLines(Iterable<LyricsLine> lines) {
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
        cues.add(_Cue(us, cues.length, indexed));
      }
    }
    cues.sort((a, b) => a.compareTo(b));
    return LyricsTimeline._(cues);
  }

  /// Number of valid line occurrences, not the number of unique texts.
  int get length => _cues.length;

  LyricsLine? at(Duration position) {
    final i = _floor(_cues, position.inMicroseconds);
    return i < 0 ? null : _cues[i].value.line;
  }

  /// Null before an explicit word clock or after an empty terminal marker.
  LyricsSegment? wordAt(Duration position) {
    final us = position.inMicroseconds;
    final i = _floor(_cues, us);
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
    final next = _advance(cues, _lineIndex, us);
    if (next != _lineIndex) _wordIndex = -1;
    _lineIndex = next;
    if (next >= 0) {
      final cue = cues[next];
      _wordIndex = _advance(cue.value.words, _wordIndex, us - cue.time);
    }
    return line;
  }
}
