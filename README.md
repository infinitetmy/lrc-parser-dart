# Dart LRC Parser & Editor

An ANTLR4-based Dart library for processing LRC lyrics files. This library supports parsing, validating, modifying, and exporting lyrics in **Normal** (line-level), **Extended** (word-level), and **Hybrid** formats.

## Features

- **Parsing**: Handles mixed formats, duplicated tags, and overly precise timestamps.
- **Validation**: Detects syntax errors, duplicate metadata keys, and logic errors.
- **Editor**: A tool to:
  - Shift timestamps.
  - Scale playback speed (speed-up/slow-down).
  - Add new lyrics (both simple and word-synced).
  - Edit metadata with type safety.
- **Flexible Export**: formatting options to output collapsed or linear LRC strings.

## Installation

The minimum SDK is Dart 2.12.0 (Flutter 2.0.0), matching antlr4 4.13.2.
For word-level editing, pass a list of `LrcWord` objects to `wordParts`.

1.  Add the ANTLR runtime to your `pubspec.yaml`.

```yaml
dependencies:
  antlr4: 4.13.2
```

2.  Import the statement in your project.

```dart
import 'package:lrc_parser/lrc_parser.dart';
```

## Build from source

The generated Dart sources are included in Git. For normal development,
run `dart pub get` and `dart test`.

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
  (cd grammar && java -jar "../$jar" -Dlanguage=Dart -visitor -no-listener -o ../build/antlr LRCMixedLexer.g4 LRCMixedParser.g4)
  cp build/antlr/LRCMixed*.dart lib/src/generated/
  dart test
)
```

The generator leaves `.tokens` and `.interp` files under the ignored `build/`
directory. For an offline rebuild with dependencies and the submodule already
available, use `dart pub get --offline` and skip the download if the jar is cached.

## Usage

### 1. Parsing LRC Content

Use the `LrcParser` class to convert a raw string into an `LrcFile` object.

```dart
import 'package:lrc_parser/lrc_parser.dart';

void main() {
  const rawLrc = """
[ti:Example Song]
[ar:Artist Name]
[00:10.00]Line one lyrics
[00:15.00]<00:15.00>Kara <00:15.50>oke <00:16.00>Mode
""";

  // Parse the string
  final lrcFile = LrcParser.parseString(rawLrc);

  // Access Metadata
  print("Title: ${lrcFile.title}");
  print("Type: ${lrc.type}"); // LrcType.hybrid

  // Access Lines
  for (var line in lrcFile.lines) {
    print("[${line.timestamp}] ${line.text}");

    // Check for sub-timestamps
    if (line.words.length > 1) {
      print("  -> Details: ${line.words}");
    }
  }
}
```

### 2. Error Handling

The parser collects errors found in the `errors` list during the parsing process.

```dart
if (lrcFile.errors.isNotEmpty) {
  print("--- Errors Detected ---");
  for (var e in lrcFile.errors) {
    // Example: Line 3: Timestamp precision too high...
    print("Line ${e.line}: ${e.message} (Found: '${e.invalidCharacter}')");
  }
}
```

### 3. Editing with `LrcEditor`

The `LrcEditor` allows you to modify an existing file or build one from scratch.

```dart
import 'package:lrc_parser/lrc_parser.dart';

// Initialize from parsed model
final editor = LrcEditor.fromModel(lrcFile);

// OR Initialize empty
// final editor = LrcEditor();

// --- Editing Metadata ---
editor.artist = "New Artist";
editor.length = Duration(minutes: 3, seconds: 45); // Sets [length:03:45]
editor.tool = "Testing"; // Sets [re:Testing]
editor.addCustomTag("any", "hello the world");

// --- Editing Lyrics ---

// 1. Time Shifting: Delay song by 500ms
editor.shiftTime(Duration(milliseconds: 500));

// 2. Speed Scaling: Convert for 1.2x speed (shorter durations)
editor.scaleTime(1 / 1.2);

// 3. Adding a new Standard Line
editor.addLyricsLine(
  timestamp: Duration(seconds: 20),
  text: "New standard line inserted chronologically"
);

// 4. Adding a new Word-Synced Line
editor.addLyricsLine(
  timestamp: Duration(seconds: 25),
  wordParts: [
    LrcWord(timestamp: Duration(seconds: 25), text: "Sin"),
    LrcWord(timestamp: Duration(milliseconds: 25500), text: "gle"),
    LrcWord(timestamp: Duration(seconds: 26), text: " Word"),
  ]
);
```

### 4. Exporting / Saving

Convert the edited content back to a string.

```dart
// Standard Output
String output = editor.format();

// Collapsed Output
// Merges identical lines (e.g. [00:10][00:20]Chorus)
String compactOutput = editor.format(isCollapsed: true);

print(compactOutput);
```

## Detail
### Parser

The core parsing logic of this library is built using **ANTLR4**.

The files inside `lib/src/generated` are **generated** from the grammar files from another repository.