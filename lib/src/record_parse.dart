part of 'lyrics.dart';

/// Selects the ANTLR execution strategy, independently of the parse scope.
enum LyricsParseStrategy { document, recordLocal }

// The LRC grammars have no lexer modes or entries spanning physical lines.
// Bound each row with its own EOF to limit prediction, while reusing the
// lexer and parser. Explicit grammar recovery nodes are also row-local.
// Unexpected ANTLR syntax recovery still uses the original document path.
LyricsParseResult? _parseRecords(
  String source,
  LyricsFormat format,
  LyricsParseScope scope,
  _Projection? projection,
  LyricsParseResult Function() loadDocument,
) {
  if (format != LyricsFormat.normal && format != LyricsFormat.enhanced) {
    return null;
  }
  if (scope == LyricsParseScope.metadataOnly) return null;

  // Match the full parser's lone-CR normalization and projected coordinates.
  final text = projection?.text ?? source.replaceAll(RegExp(r'\r(?!\n)'), '\n');
  final input = InputStream.fromString(text);
  final normal = format == LyricsFormat.normal;
  final Lexer lexer = normal ? LRCNormalLexer(input) : LRCEnhancedLexer(input);
  final newline =
      normal ? LRCNormalLexer.TOKEN_NEWLINE : LRCEnhancedLexer.TOKEN_NEWLINE;
  final errors = _Errors();
  lexer.removeErrorListeners();
  lexer.addErrorListener(errors);

  final empty = CommonTokenStream(token_source.ListTokenSource(<Token>[]));
  final Parser parser;
  final ParserRuleContext Function() entry;
  if (normal) {
    final p = LRCNormalParser(empty);
    parser = p;
    entry = scope == LyricsParseScope.lyricsOnly ? p.lyricsDocument : p.line;
  } else {
    final p = LRCEnhancedParser(empty);
    parser = p;
    entry = scope == LyricsParseScope.lyricsOnly ? p.lyricsDocument : p.line;
  }
  parser.removeErrorListeners();
  parser.addErrorListener(errors);
  parser.interpreter!.predictionMode = PredictionMode.SLL;
  parser.errorHandler = BailErrorStrategy();

  final entries = <LyricsEntry>[];
  final diagnostics = <Diagnostic>[];
  var record = <Token>[];
  try {
    while (true) {
      final token = lexer.nextToken();
      if (errors.diagnostics.isNotEmpty) return null;
      final eof = token.type == Token.EOF;
      if (!eof && token.type != newline) {
        if (projection != null && token is WritableToken) {
          final index = (token.line ?? 1) - 1;
          if (index >= 0 && index < projection.origins.length) {
            final origin = projection.origins[index];
            token.line = origin.line;
            token.charPositionInLine += origin.col;
          }
        }
        record.add(token);
        continue;
      }

      if (record.isNotEmpty) {
        final stream = CommonTokenStream(token_source.ListTokenSource(record));
        parser.setTokenStream(stream);
        if (stream.LA(1) != Token.EOF) {
          final tree = entry();
          if (stream.LA(1) != Token.EOF ||
              parser.numberOfSyntaxErrors != 0 ||
              errors.diagnostics.isNotEmpty) {
            return null;
          }
          for (final node in _walk(tree)) {
            final name = parser.ruleNames[node.ruleIndex];
            final issue = _messages.containsKey(name)
                ? Diagnostic._at(name, node.start!)
                : _valueIssue(name, node);
            if (issue != null) diagnostics.add(issue);
          }
          // Materialize only the immutable models before resetting the parser.
          entries.addAll(
            LyricsParseResult._(format, parser, tree, const []).entries,
          );
        }
        record = <Token>[];
      }
      if (eof) break;
    }
  } on ParseCancellationException {
    return null;
  }
  return LyricsParseResult._records(
    format,
    List.unmodifiable(entries),
    List.unmodifiable(diagnostics),
    loadDocument,
  );
}
