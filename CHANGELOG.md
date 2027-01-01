# Changelog

## 0.0.4

* Added target-independent SRT, WebVTT and ASS/SSA parsing and conversion,
  explicit cue intervals/attributes and duration-aware timeline lookup.
* Added validated conversion among all five decoded lyric formats, explicit
  loss policies, timing resolvers and typed conversion issues.
* Added opt-in ANTLR-only record-local traversal with full-document fallback
  for recovery and lazy full tree access.
* Added lazy normal/enhanced `LyricsScanner`, a reusable `LyricsTimeline`
  and per-player `LyricsCursor` with line and word lookups.
* Added optional `LyricsParseScope` and header-only metadata reads. The
  default full ANTLR parse and diagnostics are unchanged.

## 0.0.3

*   Added `detectLyricsFormat` and `parseLyrics` for normal LRC, enhanced LRC, Walaoke, decoded QRC and decoded KRC.
*   Added `detectAbnormalities` with line and column information for malformed tags, merged lines, invalid seconds and invalid offsets.
*   Added source-order traversal of metadata, lines, timestamps and word segments. KRC words expose both relative offsets and absolute start times.
*   Updated `LrcParser.parseTagsOnly` and `LrcParser.parseLyricsOnly` to recognize single-digit minutes.

## 0.0.2

*   Lowered the minimum Dart SDK to 2.12.0, the first null-safe release supported by ANTLR 4.13.2.
*   **Breaking change.** `LrcEditor.addLyricsLine` now accepts `List<LrcWord>` for `wordParts`. Replace each Dart 3 record `(timestamp, text)` with `LrcWord(timestamp: timestamp, text: text)`.
*   Exported `LrcWord` from `package:lrc_parser/lrc_parser.dart`.

## 0.0.1

*   **Initial release.**
*   Implemented `LrcParser` using ANTLR4 for processing of LRC files.
*   Added support for **Normal** (Line-level), **Extended** (Word-level), and **Hybrid** lyrics formats.
*   Implemented `LrcEditor` for creating and manipulating lyrics:
    *   Time shifting.
    *   Speed scaling.
    *   Metadata editing.
*   Added strict error handling for syntax errors, duplicate tags, and time-flow logic errors.
*   Added support for standard metadata tags  and custom tags.
*   Included parser method for efficient metadata reading.
