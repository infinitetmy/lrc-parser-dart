# Dart LRC Parser & Editor

## Introduction

LRC is a text format that tells a music player when to display each line of
lyrics. For example, `[00:05.50]Hello` means “show **Hello** at 5.5 seconds.”

`lrc_parser` lets you read these files in Dart or Flutter. You can use it to
display a transcript, highlight words during playback, or fix lyrics that
appear too early or too late.

## Main features

- Detect, read and convert normal LRC, enhanced LRC, Walaoke, decoded QRC/KRC, SRT, WebVTT and text ASS/SSA.
- Read the title, artist, lyric lines and individual word timings.
- Find problems such as missing brackets and lines accidentally joined together.
- Edit lyrics from scratch or from an existing parsed document, including metadata, cue/word timing, text, and all eight supported output formats.
- Shift or scale timings, collapse eligible repeated LRC timestamps, or expand occurrences into separate lines. The legacy LRC editor remains available.
- Read exact raw physical records, subtitle styling and markup separately from parsed cues.

## Installation

You need Dart 2.12 or newer, or Flutter 2.0 or newer. The parser is included
in the repository, so you can start without installing Java or ANTLR.

1. Clone this repository next to your app's folder.
2. Add the following entry under `dependencies` in your app's `pubspec.yaml`.
   Adjust the path if you cloned the repository elsewhere.

```yaml
dependencies:
  lrc_parser:
    path: ../lrc-parser-dart
```

3. Run `dart pub get` or `flutter pub get` in your app's folder.

## Read your first lyrics

Save this example as `bin/lyrics.dart` in your app and run `dart run bin/lyrics.dart`.

```dart
import 'package:lrc_parser/lrc_parser.dart';

void main() {
  const source = '''
[ti:Example]
[ar:Sam]
[00:01.00]First line
[00:03.50]Second line
''';

  final lyrics = parseLyrics(source);

  for (final tag in lyrics.metadata) {
    print('${tag.key} = ${tag.value}');
  }
  for (final line in lyrics.lines) {
    for (final time in line.timestamps) {
      print('${time.start?.inMilliseconds} ms - ${line.text}');
    }
  }
}
```

You should see this output.

```text
ti = Example
ar = Sam
1000 ms - First line
3500 ms - Second line
```

The metadata keys `ti` and `ar` mean title and artist. A line can have several
timestamps when the same words repeat. The inner loop prints each occurrence.

## Read word timings

Enhanced LRC uses angle brackets to mark when a word or phrase starts.
`parseLyrics` reads both plain and enhanced LRC by default.

```dart
import 'package:lrc_parser/lrc_parser.dart';

void main() {
  final lyrics = parseLyrics('[00:01.00]<00:01.00>Hello <00:01.50>world');
  for (final segment in lyrics.lines.first.segments) {
    print('${segment.timestamp?.start?.inMilliseconds} ms - ${segment.text}');
  }
}
```

Here, “Hello” starts at 1 second and “world” at 1.5 seconds. A segment without
its own timing has a null `timestamp`. Use `line.text` for the whole line.

## Choose a format

If you know the format, pass it explicitly, for example
`parseLyrics(source, format: LyricsFormat.normal)`. Normal mode keeps angle
brackets as text. If you're unsure, `detectLyricsFormat(source)` returns a
format or `null` when there isn't enough information.

| Format | Pass to `parseLyrics` | Example |
| --- | --- | --- |
| Normal LRC | `LyricsFormat.normal` | `[00:01.00]text` |
| Enhanced LRC (default) | `LyricsFormat.enhanced` | `[00:01.00]one <00:01.50>two` |
| Walaoke | `LyricsFormat.walaoke` | `[00:01.00]F: text` |
| Decoded QRC | `LyricsFormat.qrc` | `[1000,500]text(1000,500)` |
| Decoded KRC | `LyricsFormat.krc` | `[1000,500]<0,500,0>text` |
| SubRip | `LyricsFormat.srt` | `00:00:01,000 --> 00:00:02,000` |
| WebVTT | `LyricsFormat.webvtt` | `00:01.000 --> 00:02.000` |
| ASS/SSA | `LyricsFormat.ass` | `Dialogue: ...` with declared Events Format |

QRC and KRC must already be decoded into text. Word start times are measured
from the beginning of the track. KRC also exposes the original word offset.

## Check for errors

Read `lyrics.diagnostics` after parsing, or use `detectAbnormalities` directly.

```dart
import 'package:lrc_parser/lrc_parser.dart';

void main() {
  for (final issue in detectAbnormalities('[00:01.00]one[00:02.00]two')) {
    print(issue); // 1:13 mergedLine (Expected a newline before this tag)
  }
}
```

Line numbers start at 1 and columns start at 0. In this example, insert a
newline before the second timestamp.

## Edit and save LRC

If the lyrics appear half a second early, delay every line by 500 milliseconds.

```dart
import 'package:lrc_parser/lrc_parser.dart';

void main() {
  final file = LrcParser.parseString('[00:01.00]Hello');
  final editor = LrcEditor.fromModel(file);
  editor.shiftTime(Duration(milliseconds: 500));
  print(editor.format()); // [00:01.50]Hello
}
```

`editor.format()` returns a string you can save to an LRC file. See the
[full example](example/example.dart) and [0.0.3 release notes](CHANGELOG.md#003).

## For contributors

Run `dart pub get` and `dart test` from the repository root. To include the
shared grammar tests, run `git submodule update --init -- grammar` first.

<details>
<summary>Regenerate the Dart parser after changing the grammar</summary>

To regenerate the parser without any local ANTLR artifacts, run the following
from the repository root with Git, Java 11+, curl and sha256sum installed.
On macOS, use `shasum -a 256 -c -` in place of `sha256sum -c -`.

```sh
(
  set -e
  dart pub get
  git submodule update --init -- grammar
  mkdir -p build/antlr lib/src/generated
  jar=build/antlr-4.13.2-complete.jar
  curl -fsSL https://www.antlr.org/download/antlr-4.13.2-complete.jar -o "$jar"
  echo "eae2dfa119a64327444672aff63e9ec35a20180dc5b8090b7a6ab85125df4d76  $jar" | sha256sum -c -
  (cd grammar && java -jar "../$jar" -Dlanguage=Dart -visitor -no-listener \
    -lib grammars/shared -Xexact-output-dir -o ../build/antlr \
    grammars/*/*Lexer.g4 grammars/*/*Parser.g4)
  for file in build/antlr/*.dart; do
    expand -t 4 "$file" | sed -e 's/[[:space:]]*$//' -e '${/^$/d;}' > "lib/src/generated/${file##*/}"
  done
  dart test
)
```

The generator leaves `.tokens` and `.interp` files under the ignored `build/`
directory. For an offline rebuild with dependencies and the submodule already
available, use `dart pub get --offline` and skip the download if the jar is cached.

</details>

## Traverse without a full parse tree

For well-formed **normal or enhanced LRC**, iterate once to import/search, or
build an index once and reuse a cursor during playback:

```dart
for (final line in LyricsScanner(source).lines.take(10)) {
  print(line.text);
}
final timeline = LyricsTimeline.fromSource(source);
final lineAtSeek = timeline.at(const Duration(seconds: 35));
final cursor = timeline.cursor(); // keep across playback ticks
final currentLine = cursor.update(position);
final currentWord = cursor.word; // null if no active explicit word
final visibleLines = cursor.window(before: 5, after: 5);
final occurrences = cursor.windowOccurrences(before: 5, after: 5);
for (final occurrence in occurrences) {
  print('${occurrence.start}: ${occurrence.line.text}');
}
```

The scanner is linear and lazy; it does not attempt ANTLR error recovery.
Index building costs O(L log L + Σ W log W) for L line clocks and W word
clocks per line; repeated lines share their word index. Seeks take O(log L)
plus O(log W) for words. A cursor advances incrementally on normal playback
and uses binary search on jumps. Each cursor is independent. Before the first
clock there is no active line; ties select the last source occurrence. The
last line persists; empty word markers clear word highlighting. Repeated
line clocks replay word timings relative to the first line clock. No global
offset is automatically applied. To index other supported formats or
recovered input, use `LyricsTimeline.fromLines(parseLyrics(source, format: format).lines)`.
After each `update`, `cursor.window(before: 5, after: 5)` returns an immutable
list of up to 11 chronological line occurrences, centered on the active line.
The window contains the same `LyricsLine` objects as the timeline; leading
timestamps remain on each line, and repeated timestamps may return the same
line object more than once. It does not change the active line or word. At
the beginning or end counts are clipped. An uninitialized cursor returns an
empty list. Before the first cue or in an explicit-duration gap, there is
no center: the window takes up to `before` earlier starts and `after` upcoming
starts relative to the playback position. In an overlap it centers on the
active occurrence selected by the timeline. Normal LRC retains its final
line; duration-aware subtitles have no center after the final cue ends.
Negative counts throw `RangeError`; zero counts return just the active
occurrence, or an empty list if none is active.

For repeated leading timestamps such as `[00:10.00][00:30.00]Example`,
use `cursor.windowOccurrences()` to get two separately identifiable
`LyricsOccurrence` objects at 10 and 30 seconds. Each has `line`, the exact
`timestamp`, `start`, `duration`, `end`, and a unique `sourceOrder`.
`cursor.occurrence` and `timeline.occurrenceAt(position)` expose the active
occurrence directly. `occurrence.toLine()` returns an immutable line with
one leading timestamp and word starts shifted relative to that occurrence,
without changing the source line. Raw source token strings and coordinates
remain original; the typed `start` values carry the shifted playback clocks.
Expansion is optional and costs O(W) for W segments per expanded line. If
no expansion is needed, read `occurrence.start` and `occurrence.line.text`
directly, without rebuilding the line.

Window extraction costs O(k) time and O(k) memory for k returned occurrences,
independent of the total timeline size. Word/subtimestamp lookup uses each
line's pre-sorted word index: nearby forward ticks advance incrementally;
large jumps or backward seeks use binary search (O(log W) worst case).
Word selection is start-based: a word remains selected until the next
subclock or an empty terminal marker; QRC/KRC word durations are still
available in the model but do not change this selection rule.
Duration-aware subtitle line selection remains O(log L) per update, including
overlaps and gaps. No full-file traversal or parse is needed per playback tick.

Run `dart run benchmark/traversal.dart /path/to/input.lrc` to measure your file.

## Create and edit typed lyrics (0.0.5)

The legacy `LrcEditor` still works. For a document spanning any supported
format, use the new mutable `LyricsDocumentEditor`:

```dart
final editor = LyricsDocumentEditor(format: LyricsFormat.normal);
editor.upsertMetadata('ti', 'Example');
editor.addLine(start: Duration(seconds: 10), text: 'Hello');
editor.addLine(start: Duration(seconds: 30), text: 'Hello');

// Snapshots are immutable; later editor changes do not modify this one.
final snapshot = editor.snapshot();
editor.shiftCueBy(1, Duration(seconds: 2));
final result = editor.serialize(collapseRepeatedLrc: true);
if (result.isSuccess) {
  print(result.output); // [ti:Example], one line with starts at 10s and 32s
} else {
  for (final issue in result.issues) {
    print(issue.message);
  }
}
```

For an existing valid source, open
`LyricsDocumentEditor.fromSource(source, format: format)`. Invalid/recovered
source, invalid original timing, and a wrapped QRC envelope that cannot fit
the editable model raise `LyricsDocumentException` with diagnostics; use
the raw reader below to preserve or repair the original. The model editor
works with ordered semantic entries, not arbitrary original formatting.

- Metadata: `addMetadata`, `insertMetadata`, `upsertMetadata`,
  `replaceMetadata`, `removeMetadata` and `removeMetadataAt`. Upsert
  replaces the first exact key; remove by key removes all exact matches.
- Cues: `addLine`, `addCue`, `insertCue`, `replaceCue`,
  `updateCue` and `removeCueAt`. The metadata and cue indices are
  zero-based within their filtered lists, not physical file line numbers.
- Text: `replaceCueText` changes untimed-word text. For timed words,
  use `updateCue(segments: ...)` with explicit replacement clocks; the
  editor refuses to silently erase word timings.
- Timing: `updateCue(timestamps: ...)` replaces absolute leading timestamps
  and durations without moving the word clocks. `shiftCueBy` shifts that
  cue and its word clocks together; `shiftBy` shifts the whole document.
  `scaleBy` scales absolute clocks, durations and relative offsets.
  A failed timing transformation leaves the original entries unchanged.

For word timing, create each segment explicitly. Empty-text timed segments
can mark the end of highlighting:

```dart
final timed = LyricsDocumentEditor(format: LyricsFormat.enhanced);
timed.addLine(start: Duration(seconds: 1), segments: [
  LyricsSegment.create('First', timestamp: LyricsTimestamp.create(
      start: Duration(seconds: 1))),
  LyricsSegment.create(' phrase', timestamp: LyricsTimestamp.create(
      start: Duration(milliseconds: 1500))),
  LyricsSegment.create('', timestamp: LyricsTimestamp.create(
      start: Duration(seconds: 2))),
]);
final enhanced = timed.serialize();
```

Use `LyricsLine.create` for multiple leading clocks and/or explicit
`LyricsTimestamp.create`, `LyricsSegment.create` and
`LyricsMetadata.create` to construct immutable model records directly.
`LyricsDocument` is an immutable ordered snapshot;
`serializeLyricsEntries` serializes explicit records without reparsing a
source string; `validateLyricsEntries` reports typed clock/model issues.

### Serialize, collapse or expand

The editor uses the existing strict format converter. The default preserves
the model's existing repeated headers. `collapseRepeatedLrc: true` groups
only adjacent eligible normal/enhanced/Walaoke cues with identical content,
speaker and relative word starts; it does not cross other cues or metadata,
or collapse information that would be lost. For linear output instead:

```dart
final linear = editor.snapshot().expandedOccurrences().serialize();
```

This produces a typed snapshot with one leading timestamp per occurrence in
original entry order, moving each repeated occurrence's word clocks by
the corresponding relative offset while retaining explicit durations and
terminal markers.

Choose the destination with `serialize(to: LyricsFormat.srt)` or another
supported format. For example, construct an interval cue from scratch:

```dart
final subtitles = LyricsDocumentEditor(format: LyricsFormat.srt);
subtitles.addLine(
    start: Duration(seconds: 1),
    duration: Duration(seconds: 2),
    text: '<i>Example</i>');
final srt = subtitles.serialize();
```

| Output format | Timing and preservation |
| --- | --- |
| Normal LRC | Line starts, metadata, eligible repeated headers. |
| Enhanced LRC | Line and word starts, including terminal markers, eligible repeated headers. |
| Walaoke | Line starts and supported speaker prefixes. |
| Decoded QRC | Explicit durations for line and timed words; decoded text output. |
| Decoded KRC | Explicit durations and KRC word flags; absolute starts give relative word offsets. |
| SRT | Positive cue intervals and representable cue identifiers/settings. |
| WebVTT | Positive cue intervals, native header/blocks and supported cue fields. |
| ASS/SSA | Positive cue intervals, representable native headers/format/style and event fields; new documents use a canonical default header. |

Serialization is canonical, not a byte-for-byte file editor. Native modeled
markup and fields can survive same-format serialization where the target
can reparse the same model. Arbitrary formatting, comments or unmodeled
envelopes should be handled using the raw-source API below. Cross-format
markup translation is not automatic. The converter never invents missing
line/word durations or KRC flags; provide them explicitly or via the
documented resolvers. Inspect `result.issues` for errors or warnings.
Loss is rejected by default; opt into supported loss with
`LyricsLossPolicy.allow`. Invalid timing and unrepresentable output still
fail rather than silently changing data.

## Repair malformed decoded lyrics (0.0.6)

Use explicit, opt-in repair before opening the typed editor. Ordinary parsing
and conversion are unchanged.

```dart
final repaired = repairLyrics(source, format: LyricsFormat.enhanced);
for (final change in repaired.changes) {
  print('${change.line}:${change.column} ${change.code}');
}
for (final issue in repaired.diagnostics) {
  print(issue);
}
if (repaired.isValid) {
  final editor = LyricsDocumentEditor.fromSource(repaired.source,
      format: LyricsFormat.enhanced);
}
```

Safe mode closes grammatically recognized complete LRC/decoded QRC/KRC
timing delimiters (including enhanced word markers), closes a simple
unclosed metadata tag at end of line, and separates recognized merged
records. Set `mode: LyricsRepairMode.bestEffort` to additionally normalize
LRC seconds overflow (e.g. 00:65.20 becomes 01:05.20). Both preserve all
unmodified source text and existing line endings. Inserted line separators
follow the current physical line, or the preceding line at EOF.

Repair revalidates proposed edits with ANTLR and accepts them only if
diagnostics strictly decrease without introducing other errors. The result
contains the original diagnostics, applied edits, remaining diagnostics,
format, and revised source. Each edit's zero-based UTF-16 offset and
one-based line / zero-based column describe the source immediately before
that edit (application order). Valid inputs are unchanged. Incomplete or
ambiguous clocks, surplus brackets, subtitle structure/interval/markup
errors and wrapped QRC are reported without speculative edits. No guessed
timings, lyric text replacement, sorting or filesystem writes occur. Use
the editor for explicit corrections and the timeline for sorted playback.

## Read and preserve raw source records

Use the raw reader when you need original subtitle markup, style declarations,
unknown records, or formatting rather than a canonical typed export. It
supports all eight decoded text formats and keeps the supplied Dart source
string exactly, including the BOM, blank lines and original line endings.

```dart
final raw = readRawLyrics(source, format: LyricsFormat.webvtt);
for (final record in raw.records) {
  if (record.kinds.contains(RawLyricsRecordKind.style) ||
      record.kinds.contains(RawLyricsRecordKind.cueText)) {
    print(record.body); // unmodified CSS or cue payload
  }
}
assert(raw.toSource() == source);
```

Each record exposes its 1-based physical `line`, zero-based UTF-16
`startOffset`, `contentEndOffset` and `endOffset`, exact `body` and
`lineEnding`, and format-aware `kinds`. `record.raw` includes its
terminator. A subtitle cue may span multiple physical records; `record.cue`
links a recognized identifier, timing or payload record to its parsed cue.
`record.modelText` is the existing parser's text model, which may still
contain markup or control syntax; `record.plainText` is nullable and only
exposed for a safely mapped plain payload. Interpret HTML, CSS, ASS overrides
or other markup with your own appropriate processor. This library does not
execute, render, decode or sanitize markup.

Read the diagnostics separately from the exact source strings. Unknown and
malformed records are retained even if a normalized model is unavailable.
Pass the explicit format when detection is ambiguous. For binary/encrypted
QRC or KRC, supply the already-decoded text.

Use `raw.replaceRecord(line, newBody)` for an intentional lossless
source-record edit, where `newBody` contains no line separator. It returns
a new document, preserves every other record and the original terminator,
and exposes the resulting parser diagnostics. For a safely mapped single
plain-text payload, `raw.replacePlainText(line, newText)` additionally
checks that the parsed timing, structure and other entries have not changed;
it rejects markup, inline timing, unsafe replacement or recovery with a
`RawLyricsEditException`. To keep exact styles, unknown blocks and file
formatting in a same-format edit, prefer this raw-source API rather than a
canonical conversion.

## Parse only the records you need

```dart
// Includes tags anywhere, even after the last timed line.
final allTags = parseLyrics(source, scope: LyricsParseScope.metadataOnly);
// Stops at the first lyric header; deliberately excludes later tags.
final header = parseLyrics(source, scope: LyricsParseScope.metadataOnly,
    metadataStrategy: LyricsMetadataStrategy.headerOnly);
final body = parseLyrics(source, format: LyricsFormat.normal,
    scope: LyricsParseScope.lyricsOnly);
```

The full parser is still the default. In a scoped result the other category is
empty: for instance, `allTags.lines` and `body.metadata` are empty. Only the
selected records go into ANTLR. Diagnostics refer to original source lines
and columns, not a renumbered extract. Use the full parse for input validation,
especially when unrelated records have been accidentally merged. For decoded
QRC, scoped reads accept either the usual single-track XML wrapper or plain
text. Normal LRC preserves angle-bracket text; enhanced LRC exposes word times.

## Compatibility parser performance

Existing callers of the released `LrcParser.parseString` and
`LrcParser.parseLyricsOnly` need no API change. Clean LRC is parsed one
physical record at a time using the generated mixed ANTLR grammar, a shared
lexer, bounded per-record token streams, and the original document-wide legacy
visitor. The fast path
requires complete record consumption and no syntax/recovery nodes. Malformed
records fall back to the original document/timed-section entry point, keeping
legacy recovery and diagnostics. The legacy header-only
`LrcParser.parseTagsOnly` remains unchanged.

Compatibility results keep `LrcFile`, `LrcLine`, `LrcWord` and
`LrcParseError` signatures. Enhanced lines with multiple leading timestamps
now expand into one legacy line per occurrence, with word clocks shifted
relative to the first leading stamp. Explicit empty subclocks (including
terminal markers) now appear as empty-text `LrcWord` entries so their
playback timing is not lost; joining the words still produces the same text.
Renderers can ignore the empty text but use its timestamp to clear highlighting.
The older release discarded these markers. Measure the compatibility parser on
synthetic data with `dart run benchmark/legacy_parse.dart 2000 5` (line count
and measured runs). For timeline lookup, scoped
parsing and conversion, use the newer APIs below.

## ANTLR-only record-local parsing

```dart
final result = parseLyrics(source,
    format: LyricsFormat.enhanced,
    strategy: LyricsParseStrategy.recordLocal);
final timeline = LyricsTimeline.fromLines(result.lines);
if (result.strategy == LyricsParseStrategy.document) {
  // Full parser was used instead, e.g. for unsupported syntax recovery.
}
```

For normal or enhanced LRC, this opt-in strategy uses the generated ANTLR
lexer and parser with bounded token streams for each physical record. The
recognizers are reused, each record must consume all its tokens, and the
original source coordinates and immutable model are retained. Trees are
released after each record. The default document strategy is unchanged.

Explicit grammar recovery rules (missing delimiters, merged lines, etc.)
and invalid timestamp/offset values now produce diagnostics locally without
reparsing unrelated lines. This is recovery, not source rewriting; use
`repairLyrics` for opt-in corrections. Unexpected lexer/parser syntax
errors or unconsumed tokens still fall back to the original full-document
parser, rather than returning ambiguous partial results.
Walaoke, QRC and KRC keep their existing document parser. Metadata-only
scope continues to use the existing selective metadata parser; lyrics-only
scope uses record-local parsing of the selected records. The handwritten
scanner remains a separate non-validating alternative.

The result's `strategy` reports which path actually completed. Accessing
`result.tree`, `result.parser` or iterating `result.contexts(...)` lazily
builds the original ANTLR full-document tree once, so clients needing
tree traversal retain the existing behavior but incur its cost.
For playback use `result.lines` and the timeline/cursor directly.

Benchmark this public path on your own LRC with
`dart run benchmark/record_parse.dart /path/to/file.lrc normal 3` (or
`enhanced`). The benchmark checks model and diagnostic equivalence and
reports timings only; it does not emit lyric content.

## Convert between supported lyrics formats

```dart
final result = convertLyrics(source,
    from: LyricsFormat.enhanced,
    to: LyricsFormat.krc,
    lineDuration: (line, occurrence) => knownLineDuration(line, occurrence),
    wordDuration: (line, occurrence, segment) => knownWordDuration(segment),
    krcWordFlag: 0);
if (result.isSuccess) {
  final converted = result.output!;
} else {
  for (final issue in result.issues) {
    print(issue.code);
  }
}
```

Conversion operates on decoded text: normal LRC, enhanced LRC, Walaoke,
QRC, KRC and plain subtitle cue formats (SRT, WebVTT, ASS/SSA). It does
not encrypt/decrypt QRC or KRC containers. All 64
source/target combinations are available where the input and output
formats can actually represent the data. Malformed inputs and invalid
timings are rejected. Metadata and raw clock values (including an
explicit global offset tag) are not silently applied or rewritten.

Strict `LyricsLossPolicy.reject` is the default. For intentional loss,
choose `LyricsLossPolicy.allow` and check the typed warnings in
`result.issues`. A result can have warnings and valid output, but a fatal
error always leaves `result.output` null. The converter reports lost
line/word durations, lost speaker or flag fields, timing precision
truncation and unsupported word layouts or overlapping intervals.
It verifies the written output using the target ANTLR parser and
compares the resulting text and timing model.

No unknown end or word times are automatically fabricated. QRC/KRC and subtitle cues
require explicit durations: pass the optional callbacks above when the
source has no durations. KRC word flags absent in the source require
an explicit `krcWordFlag` value. A caller who does not have the required
timing data receives a typed error, even with lossy conversion enabled.

Same-format conversion validates the source and returns the original
decoded text without normalizing it.

## Read and convert subtitle cues

```dart
final result = parseLyrics(source, format: LyricsFormat.srt);
for (final line in result.lines) {
  final cue = line.timestamps.single;
  print(cue.start); // Explicit cue start
  print(cue.end);   // Explicit cue end, if valid
}
final timeline = LyricsTimeline.fromSource(source, format: LyricsFormat.srt);
final currentCue = timeline.cursor().update(playerPosition);
```

Supported subtitle formats are canonical indexed SRT (comma-millisecond
timestamps), WebVTT (WEBVTT header; dot-millisecond timestamps with optional
hours) and text ASS/SSA Dialogue events (centisecond timestamps). SSA uses
`LyricsFormat.ass`. All expose multiline text or raw ASS control text and
explicit start/duration/end values in the shared model. `line.attributes`
retains cue identifiers, raw SRT/VTT settings and ASS Dialogue attributes.

SRT and WebVTT require empty lines between cues. ASS/SSA requires an
`[Events]` section and valid declared `Format` with unique Start, End and
final Text fields; commas within Text are kept. The parser reports invalid
clock ranges, missing/invalid event fields, invalid intervals and WebVTT
start/block ordering. It does not render styles, interpret WebVTT inline
markup or turn ASS karaoke/control tags into invented word timings. Style,
comment, region, header and other raw records are preserved as metadata;
ASS controls stay in raw dialogue text. SRT has no metadata records.

The subtitle grammars parse document structure. The scope option filters
the resulting metadata or lyric model; for WebVTT/ASS, the structural tree
remains accessible because validation and ASS field order require reading
its structure. SRT metadata-only skips its body entirely. The older five
formats retain their existing selective/record-local behavior. Subtitle
formats use the document parser even if record-local was requested.

Subtitle timelines from source respect explicit half-open [start,end)
intervals by default. They return null during gaps and after the last cue;
if cues overlap, the later active start wins, with source order breaking
ties, and an earlier cue can reappear when a later cue ends. For a model
you already parsed, use
`LyricsTimeline.fromLines(result.lines, respectDurations: true)`.
The original start-only timeline behavior remains the default for
`fromLines` and normal LRC playback.

Conversion to SRT, WebVTT and ASS requires a positive explicit cue duration,
or a caller-supplied line-duration resolver when the input is start-only.
SRT/WebVTT writers use millisecond precision; ASS uses centiseconds and
canonical default styling. Cross-format losses (metadata/offset tags, cue
attributes, word timings, line ends, precision, speaker and multiline text)
are reported explicitly. A strict conversion refuses loss; opt in with
`LyricsLossPolicy.allow` only if the reported loss is intentional. Ordinary
ASS hard line breaks can be mapped to multiline text, but ASS override,
karaoke, soft-break and hard-space controls are not silently converted.
Same-format validation preserves the original decoded text. The LRC editor
and scanner remain LRC-specific; use the generic parse/convert APIs for
subtitles.

All grammar definitions are shared and target-independent. The repository
adds portable SRT, WebVTT and ASS/SSA grammars and their ANTLR-generated Dart
parsers, using the same version and generation procedure as the earlier
formats.

## Shared grammar regression tests

The grammar submodule contains `test/subtitle_cases.json`, a synthetic,
cross-format fixture catalogue covering positive, boundary and negative
cases for all eight formats. The dedicated test checks both generated ANTLR
grammars and the public Dart parser, including normalized text, timestamps,
source positions, diagnostics, overflow-conversion errors, and parity of
document/record-local parsing and metadata/lyrics scopes.

From the Dart repository root:

```sh
git submodule update --init --recursive
dart pub get

# All 111 shared grammar cases plus catalogue coverage
dart test test/shared_grammar_fixture_test.dart --reporter expanded

# One format, all categories
dart test test/shared_grammar_fixture_test.dart --name '^srt / '

# One format's negative or boundary cases
dart test test/shared_grammar_fixture_test.dart --name '^srt / negative /'
dart test test/shared_grammar_fixture_test.dart --name '^enhanced / boundary /'

# Every format separately
for f in normal enhanced walaoke qrc krc srt webvtt ass; do
  dart test test/shared_grammar_fixture_test.dart --name "^$f / "
done

# All repository tests, including conversion and timeline tests
dart test --reporter expanded
```

A structurally recognized input may still be invalid. For example, LRC
`[00:60.00]Example` fits the grammar but the Dart consumer reports
`invalidSeconds`; malformed SRT separators produce native ANTLR syntax
errors. Recovery-rule matches, consumer diagnostics and syntax errors are
distinct fixture outcomes. ASS includes the SSA event-layout subset, not a
style renderer. The catalogue is representative regression coverage, not
an exhaustive proof for every possible string.

The shared test explicitly skips with a submodule-initialization message if
the fixture is absent. Run it from the repository checkout with the grammar
submodule initialized; generated package sources alone do not contain the
fixture catalogue.


## Format compatibility utilities (0.0.7)

### Typed and custom metadata

All five decoded LRC-family formats accept custom metadata keys, including
Unicode names and the standard `[#:]` comment tag. Keys may not be empty;
numeric-only keys, leading dots, whitespace/control characters and
reserved delimiters (`[]:<>(),"`) are not accepted, so metadata remains
distinguishable from time tags. Unknown keys and their original values are
retained in source order.

```dart
final metadata = parseLyrics(source).metadataView;
final String? title = metadata.title;
final Duration? length = metadata.length;
final Duration? offset = metadata.offset;
final custom = metadata.rawValue('番組');
final duplicates = metadata.values('番組');
```

The same view is exposed on `LyricsDocument` and
`LyricsDocumentEditor`. Standard string getters are title, artist, album,
author, lyricist, creator, tool (re preferred over tool), version and
comment. Standard getters use case-insensitive keys and the last matching
value; invalid or absent length/offset values return null. Custom
`rawValue` and `values` use exact keys; individual metadata records remain
available through the original API.

### Offset-aware playback and simultaneous cues

```dart
final timeline = LyricsTimeline.fromSource(source,
    format: LyricsFormat.enhanced, applyMetadataOffset: true);
final occurrences = timeline.activeOccurrencesAt(position);
final cursor = timeline.cursor();
cursor.update(position);
final simultaneous = cursor.activeOccurrences;
```

Applying the LRC metadata offset is opt-in. A positive offset displays cues
sooner; a negative offset displays them later. An explicit
`offset: Duration(...)` overrides metadata, including zero.
`LyricsTimeline.fromLines(..., offset: ...)` supports a caller-provided
offset; raw cue and word clocks are unchanged. The active-occurrence
API returns all equal-start LRC cues or overlapping duration-aware subtitle
cues; `activeLinesAt` returns their source lines. Single-cue lookup keeps
the existing selection rule.

For Walaoke, `LyricsTimeline.fromSource(..., format: LyricsFormat.walaoke)`
inherits the last singer prefix in source order (initial M:); explicit
`line.singer` remains null for unmarked lines. Use
`occurrence.effectiveSinger` or `cursor.effectiveSinger` for display.
Disable inheritance with `inheritWalaokeSinger: false`. When constructing
a timeline from lines, opt in with `inheritWalaokeSinger: true`.

### Native subtitle inline timing

WebVTT and ASS/SSA preserve their native markup in the normal model.
The opt-in timing view exposes karaoke/inline spans without rewriting
the source cue:

```dart
final timings = cue.readSubtitleTiming(LyricsFormat.webvtt);
for (final span in timings.spans) {
  print('${span.start}: ${span.payload}');
}
```

WebVTT inline clocks are absolute and must increase strictly inside the cue.
ASS `\k`, `\K`, `\kf`, and `\ko` supply centisecond syllable durations.
Each span exposes absolute start/duration, native raw string, payload,
marker and UTF-16 offsets into the cue payload. Concatenate the span
`raw` fields to reproduce that payload, including controls and styling.
`span.segment` exposes a typed segment. The timing view is not an HTML or
ASS renderer; markup may remain in the payload. Invalid or ambiguous
timing is reported through `issues`; `\kt` absolute karaoke offset is
not interpreted. No missing timing is guessed. Cache the result per cue
for repeated rendering.

References: [LRC format](https://en.wikipedia.org/wiki/LRC_(file_format)),
[WebVTT specification](https://www.w3.org/TR/webvtt1/),
[Aegisub ASS karaoke tags](https://aegisub.org/docs/latest/ass_tags/#karaoke-effect).
