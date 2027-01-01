part of 'lyrics.dart';

/// Selects the ANTLR execution strategy, independently of the parse scope.
enum LyricsParseStrategy { document, recordLocal }

// A successful local parse has consumed every token on each selected record
// and has no grammar or value diagnostics. Recovery is deliberately left to
// the full document parser, where all rules retain their original context.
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
  // Metadata projection is already short and may stop at the first clock.
  // Keep its exact existing entry-rule/recovery behavior.
  if (scope == LyricsParseScope.metadataOnly) return null;

  final text = projection?.text ?? source;
  final entries = <LyricsEntry>[];
  var row = 1;
  var pos = 0;
  while (pos < text.length) {
    final nl = text.indexOf(_newline, pos);
    final end = nl < 0 ? text.length : nl;
    if (pos < end) {
      final input = InputStream.fromString(text.substring(pos, end));
      final errors = _Errors();
      final Lexer lexer = format == LyricsFormat.normal
          ? LRCNormalLexer(input)
          : LRCEnhancedLexer(input);
      lexer.removeErrorListeners();
      lexer.addErrorListener(errors);
      final stream = CommonTokenStream(lexer);
      stream.fill();
      if (errors.diagnostics.isNotEmpty) return null;

      final origin =
          projection == null ? _Origin(row, 0) : projection.origins[row - 1];
      for (final token in stream.getTokens()!) {
        if (token is WritableToken) {
          token.line = origin.line;
          token.charPositionInLine += origin.col;
        }
      }

      // For blank/BOM-only records there are no visible tokens to parse.
      if (stream.LA(1) != Token.EOF) {
        final Parser parser;
        final ParserRuleContext Function() entry;
        if (format == LyricsFormat.normal) {
          final p = LRCNormalParser(stream);
          parser = p;
          entry =
              scope == LyricsParseScope.lyricsOnly ? p.lyricsDocument : p.line;
        } else {
          final p = LRCEnhancedParser(stream);
          parser = p;
          entry =
              scope == LyricsParseScope.lyricsOnly ? p.lyricsDocument : p.line;
        }

        parser.removeErrorListeners();
        parser.addErrorListener(errors);
        parser.interpreter!.predictionMode = PredictionMode.SLL;
        parser.errorHandler = BailErrorStrategy();
        final ParserRuleContext tree;
        try {
          tree = entry();
        } on ParseCancellationException {
          return null;
        }
        // The single-record line rule does not include EOF itself.
        if (stream.LA(1) != Token.EOF ||
            parser.numberOfSyntaxErrors != 0 ||
            errors.diagnostics.isNotEmpty) {
          return null;
        }
        for (final node in _walk(tree)) {
          final name = parser.ruleNames[node.ruleIndex];
          if (_messages.containsKey(name) || _valueIssue(name, node) != null) {
            return null;
          }
        }
        // Use the same ANTLR model extraction as the default full parser.
        // Retain only the immutable output model, not each record's tree.
        entries.addAll(
          LyricsParseResult._(format, parser, tree, const []).entries,
        );
      }
    }
    if (end == text.length) break;
    pos = end + 1;
    if (text.codeUnitAt(end) == 13 &&
        pos < text.length &&
        text.codeUnitAt(pos) == 10) {
      pos++;
    }
    row++;
  }
  return LyricsParseResult._records(
    format,
    List.unmodifiable(entries),
    loadDocument,
  );
}
