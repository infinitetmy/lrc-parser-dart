import 'package:antlr4/antlr4.dart';
import 'generated/LRCMixedLexer.dart';
import 'generated/LRCMixedParser.dart';
import 'lrc_error_listener.dart';
import 'lrc_handler.dart';
import 'model/list_token_source.dart' as token_source;
import 'model/lyrics_model.dart';

/// Fast path for the compatibility API, using the same mixed grammar and
/// visitor as the document parser. A single lexer preserves document-wide
/// token coordinates. Each row receives a bounded token stream with its own
/// EOF, preventing ANTLR prediction from looking across later records.
///
/// Return null on a syntax error, recovery rule or incomplete record. The
/// caller then uses its original document parser/entry point for tolerance
/// and identical recovery diagnostics.
LrcFile? parseLegacyRecords(String source) {
  final errors = LrcErrorListener();
  final lexer = LRCMixedLexer(InputStream.fromString(source));
  lexer.removeErrorListeners();
  lexer.addErrorListener(errors);
  // Reuse the parser but reset its input and state for each bounded row.
  final parser = LRCMixedParser(
      CommonTokenStream(token_source.ListTokenSource(<Token>[])));
  parser.removeErrorListeners();
  parser.addErrorListener(errors);
  parser.interpreter!.predictionMode = PredictionMode.SLL;
  parser.errorHandler = BailErrorStrategy();

  // Keep one visitor across all records: duplicate-tag diagnostics,
  // classification and eventual chronological sorting remain document-wide.
  final visitor = LrcHandler();
  var record = <Token>[];
  try {
    while (true) {
      final token = lexer.nextToken();
      if (errors.errors.isNotEmpty) return null;
      final eof = token.type == IntStream.EOF;
      if (!eof && token.type != LRCMixedParser.TOKEN_NEWLINE) {
        record.add(token);
        continue;
      }
      if (record.isNotEmpty) {
        final stream = CommonTokenStream(token_source.ListTokenSource(record));
        parser.setTokenStream(stream);
        // Hidden-only records have no model entries.
        if (stream.LA(1) != IntStream.EOF) {
          final tree = parser.line();
          if (stream.LA(1) != IntStream.EOF ||
              parser.numberOfSyntaxErrors != 0 ||
              errors.errors.isNotEmpty ||
              _hasRecovery(tree)) {
            return null;
          }
          visitor.visit(tree);
        }
        record = <Token>[];
      }
      if (eof) break;
    }
  } on ParseCancellationException {
    return null;
  }
  return visitor.getResult(errors.errors);
}

/// Grammar recovery alternatives can match malformed input without producing
/// an ANTLR syntax error. Do not treat such records as validated fast parses.
bool _hasRecovery(ParserRuleContext root) {
  final pending = <ParseTree>[root];
  while (pending.isNotEmpty) {
    final node = pending.removeLast();
    if (node is ErrorNode) return true;
    if (node is! ParserRuleContext) continue;
    switch (node.ruleIndex) {
      case RULE_mergedLine:
      case RULE_missingClosingBracket:
      case RULE_extraClosingBracket:
      case RULE_incompleteTag:
      case RULE_missingWordClose:
      case RULE_incompleteWordTag:
      case RULE_unexpectedText:
        return true;
    }
    final children = node.children;
    if (children != null) pending.addAll(children);
  }
  return false;
}
