# Changelog

## 0.0.7

- Support Unicode and custom metadata keys in decoded lyric grammars and expose typed standard metadata views while retaining ordered raw tags.
- Add opt-in offset-aware timeline lookup and simultaneous active cue traversal, with Walaoke singer inheritance preserving explicit markers.
- Add opt-in WebVTT inline and ASS karaoke timing spans without altering native markup or existing conversion behavior.

## 0.0.6

- Add opt-in `repairLyrics` with safe structural repairs, explicit best-effort clock rollover and ANTLR revalidation.
- Expose replayable source edits and original/remaining diagnostics without changing existing parser defaults.
- Keep ambiguous timing, native subtitle markup and unrepairable structures intact.
- Reuse ANTLR lexer/parser in record-local parsing and preserve grammar diagnostics per record; unexpected syntax recovery still falls back to full-document parsing.
- Add deterministic malformed-input parity tests and synthetic performance benchmark.

## 0.0.5

* Added public immutable model creation helpers and document editing utilities
  for metadata, cue/segment text and timing changes.
* Added strict model-based serialization to all supported decoded lyric and
  subtitle formats, with optional repeated-timestamp collapsing and one-occurrence-per-line expansion where safe.
* Added raw-source documents and physical records with exact text, original
  source positions, line endings, format-aware blocks and safe raw edits.
  Keep style, markup and unknown source content separate from the typed
  editing model without introducing an HTML dependency.
* Existing parser, LRC editor, timeline/cursor and converter APIs remain
  available; the minimum SDK remains Dart 2.12.

## 0.0.4

* Added target-independent SRT, WebVTT and ASS/SSA parsing and conversion,
  explicit cue intervals/attributes and duration-aware timeline lookup.
* Added validated conversion among all five decoded lyric formats, explicit
  loss policies, timing resolvers and typed conversion issues.
* Added opt-in ANTLR-only record-local traversal with full-document fallback
  for recovery and lazy full tree access.
* Added lazy normal/enhanced `LyricsScanner`, a reusable `LyricsTimeline`
  and per-player `LyricsCursor` with line and word lookups, immutable windows
  and timestamp occurrences (including correctly shifted repeat word clocks).
* Accelerated legacy `LrcParser.parseString` and `parseLyricsOnly` with
  validated bounded ANTLR record parsing, preserving whole-document fallback.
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
