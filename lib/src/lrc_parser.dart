import 'package:antlr4/antlr4.dart';
import 'model/lyrics_model.dart';
import 'generated/LRCMixedLexer.dart';
import 'generated/LRCMixedParser.dart';
import 'lrc_handler.dart';
import 'legacy_record_parse.dart';
import 'lrc_error_listener.dart';
import 'lyrics.dart';

class LrcParser {
  static bool _startsTime(int type) =>
      type == LRCMixedParser.TOKEN_TIME_NUM ||
      type == LRCMixedParser.TOKEN_DIGIT;

  /// Parses a raw LRC string and returns an [LrcFile] object.
  ///
  /// Well-formed records use a validated, record-local ANTLR path. Inputs
  /// requiring recovery fall back to the original document parser.
  static LrcFile parseString(String rawLrcContent) =>
      parseLegacyRecords(rawLrcContent) ?? _parseDocument(rawLrcContent);

  static LrcFile _parseDocument(String rawLrcContent) {
    final input = InputStream.fromString(rawLrcContent);

    // 1. Setup Lexer
    final lexer = LRCMixedLexer(input);

    // 2. Setup Error Listener to capture syntax errors
    final errorListener = LrcErrorListener();

    // Remove default console listeners and add our custom one
    lexer.removeErrorListeners();
    lexer.addErrorListener(errorListener);

    final tokens = CommonTokenStream(lexer);

    // 3. Setup Parser
    final parser = LRCMixedParser(tokens);
    parser.removeErrorListeners();
    parser.addErrorListener(errorListener);

    // 4. Generate Parse Tree (starting at rule 'lrcFile')
    final tree = parser.lrcFile();

    // 5. Run Visitor (Processor) to extract data
    final visitor = LrcHandler();
    visitor.visit(tree);

    // 6. Return result with captured errors
    return visitor.getResult(errorListener.errors);
  }

  /// Optimized Tag Parser
  /// Manually pulls tokens only until the lyrics start.
  /// Prevents tokenizing the entire file.
  static Map<String, String> parseTagsOnly(String inputContent) {
    final parsed = parseLyrics(inputContent,
        scope: LyricsParseScope.metadataOnly,
        metadataStrategy: LyricsMetadataStrategy.headerOnly);
    return {for (final tag in parsed.metadata) tag.key: tag.value};
  }

  /// Lyrics Parser
  /// Uses the same validated record-local fast path as [parseString], with
  /// the original timed-section recovery behavior as fallback.
  static List<LrcLine> parseLyricsOnly(String inputContent) =>
      parseLegacyRecords(inputContent)?.lines ??
      _parseLyricsDocument(inputContent);

  static List<LrcLine> _parseLyricsDocument(String inputContent) {
    final input = InputStream.fromString(inputContent);
    final lexer = LRCMixedLexer(input);
    final tokens = CommonTokenStream(lexer);

    // Force load (lexing happens here)
    tokens.fill();

    // Find start index of lyrics to skip parsing tags
    int startIndex = 0;
    final allTokens = tokens.getTokens();
    if (allTokens != null) {
      for (int i = 0; i < allTokens.length - 2; i++) {
        if (allTokens[i].type == LRCMixedParser.TOKEN_TAG_OPEN &&
            _startsTime(allTokens[i + 1].type) &&
            allTokens[i + 2].type == LRCMixedParser.TOKEN_COLON) {
          startIndex = i;
          break;
        }
      }
    }

    tokens.seek(startIndex);

    final parser = LRCMixedParser(tokens);
    parser.removeErrorListeners();

    try {
      final tree = parser.timeSection();
      final visitor = LrcHandler();
      visitor.visitTimeSection(tree);
      return visitor.getResult([]).lines;
    } catch (e) {
      return [];
    }
  }
}
