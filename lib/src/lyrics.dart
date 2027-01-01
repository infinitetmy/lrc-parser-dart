import 'package:antlr4/antlr4.dart';

import 'metadata_key.dart';

import 'generated/KRCLexer.dart';
import 'generated/KRCParser.dart';
import 'generated/LRCEnhancedLexer.dart';
import 'generated/LRCEnhancedParser.dart';
import 'generated/LRCNormalLexer.dart';
import 'generated/LRCNormalParser.dart';
import 'generated/QRCLexer.dart';
import 'generated/QRCParser.dart';
import 'generated/WalaokeLexer.dart';
import 'generated/WalaokeParser.dart';
import 'generated/SrtLexer.dart' as srt_lexer;
import 'generated/SrtParser.dart' as srt_parser;
import 'generated/VttLexer.dart' as vtt_lexer;
import 'generated/VttParser.dart' as vtt_parser;
import 'generated/AssLexer.dart' as ass_lexer;
import 'generated/AssParser.dart' as ass_parser;
import 'model/list_token_source.dart' as token_source;

part 'traversal.dart';
part 'metadata.dart';
part 'scanner.dart';
part 'timeline.dart';
part 'scope.dart';
part 'record_parse.dart';
part 'subtitle_parse.dart';

enum LyricsFormat { normal, enhanced, walaoke, qrc, krc, srt, ass, webvtt }

final _millisecondHeader = RegExp(r'\[\d+,\d+\]');
final _singerMarker = RegExp(r'[MFD]:');

/// Identifies the format of decoded lyrics, or returns null if ambiguous.
///
/// This checks the structure of the tags, not the validity of their values.
/// An LRC word timestamp takes precedence over a Walaoke singer prefix.
/// Calling this function does not change the default parser in [parseLyrics].
LyricsFormat? detectLyricsFormat(String source) {
  final subtitle = _detectSubtitle(source);
  if (subtitle != null) return subtitle;
  final hasEnvelope = source.contains('<QrcInfos');
  if (hasEnvelope || _millisecondHeader.hasMatch(source)) {
    // The line headers are identical. Only count word markers that belong
    // to timed lines, so punctuation in metadata cannot decide the format.
    var qrc = false;
    if (hasEnvelope || source.contains('(')) {
      final result = parseLyrics(source.trimLeft(), format: LyricsFormat.qrc);
      final tree = result.tree as QrcFileContext;
      if (tree.XML_START() != null && tree.XML_END() != null) {
        return LyricsFormat.qrc;
      }
      qrc = result.contexts('wordTime').isNotEmpty;
    }
    final krc = source.contains('<') &&
        parseLyrics(source, format: LyricsFormat.krc)
            .contexts('wordTime')
            .isNotEmpty;
    if (qrc && krc) return null;
    if (qrc) return LyricsFormat.qrc;
    if (krc) return LyricsFormat.krc;
  }

  if (!source.contains('[')) return null;
  final lrc = parseLyrics(source);
  if (lrc.contexts('subtimeTag').isNotEmpty) return LyricsFormat.enhanced;
  if (lrc.contexts('timeTag').isEmpty) return null;
  if (_singerMarker.hasMatch(source) &&
      parseLyrics(source, format: LyricsFormat.walaoke)
          .contexts('singer')
          .isNotEmpty) {
    return LyricsFormat.walaoke;
  }
  return LyricsFormat.normal;
}

class Diagnostic {
  final String code;
  final int line;
  final int column;
  final String message;

  const Diagnostic(this.code, this.line, this.column, this.message);

  Diagnostic._at(String code, Token start)
      : this(code, start.line ?? 1, start.charPositionInLine, _messages[code]!);

  @override
  String toString() => '$line:$column $code ($message)';
}

const _messages = {
  'missingClosingBracket': 'Missing ]',
  'extraClosingBracket': 'Unexpected ] after a closed tag',
  'incompleteTag': 'Incomplete or malformed tag',
  'missingWordClose': 'Missing closing delimiter on word timing',
  'incompleteWordTag': 'Incomplete word timing',
  'mergedLine': 'Expected a newline before this tag',
  'unexpectedText': 'Expected a tag at the start of the line',
  'invalidOffset': 'Expected a representable integer offset in milliseconds',
  'invalidLength': 'Expected a representable mm:ss track duration',
  'invalidSeconds': 'Seconds must be between 0 and 59',
};

final _integer = RegExp(r'^[+-]?[0-9]+$');

// Validate values only on complete tags. Keep the original parse tree and
// report the position of the offending field, even on recovered lines.
Diagnostic? _valueIssue(String name, ParserRuleContext node) {
  if (name == 'idLine') {
    final parts = _metadataParts(node);
    final key = parts?.key.toLowerCase();
    final value = parts?.value;
    if (value is ParserRuleContext) {
      if (key == 'offset' && _parseMetadataOffset(value.text) == null) {
        return Diagnostic._at('invalidOffset', value.start!);
      }
      if (key == 'length' && _parseMetadataLength(value.text) == null) {
        return Diagnostic._at('invalidLength', value.start!);
      }
    }
  }
  // LRC has a colon before seconds. QRC and KRC use a millisecond pair.
  if ((name == 'timeTag' || name == 'subtimeTag') &&
      node.getChild(2)?.text == ':') {
    final seconds = node.getChild(3);
    if (seconds is TerminalNode) {
      final value = int.tryParse(seconds.text ?? '');
      if (value == null || value >= 60) {
        return Diagnostic._at('invalidSeconds', seconds.symbol);
      }
    }
  }
  return null;
}

class LyricsParseResult {
  /// The grammar used to parse this input, including the enhanced default.
  final LyricsFormat format;

  /// Strategy actually used to extract entries. Record-local requests can
  /// fall back to document parsing if local parsing is not supported or
  /// ANTLR cannot consume a record without syntax recovery.
  final LyricsParseStrategy strategy;
  final List<Diagnostic> diagnostics;
  final Parser? _documentParser;
  final ParserRuleContext? _documentTree;
  final List<LyricsEntry>? _recordEntries;
  final LyricsParseResult Function()? _loadDocument;
  late final LyricsParseResult? _document = _loadDocument?.call();

  /// The normal full-document ANTLR parser, created on demand when parsing
  /// record-locally. Accessing this or [tree] incurs the full parse cost.
  Parser get parser => _documentParser ?? _document!.parser;

  /// The original document parse tree, even when entries were read locally.
  ParserRuleContext get tree => _documentTree ?? _document!.tree;

  LyricsParseResult._(
      this.format, Parser parser, ParserRuleContext tree, this.diagnostics)
      : strategy = LyricsParseStrategy.document,
        _documentParser = parser,
        _documentTree = tree,
        _recordEntries = null,
        _loadDocument = null;

  LyricsParseResult._records(
      this.format, this._recordEntries, this.diagnostics, this._loadDocument)
      : strategy = LyricsParseStrategy.recordLocal,
        _documentParser = null,
        _documentTree = null;

  // Subtitle formats have a structural full-document tree and materialize
  // their model directly because their cue rules differ from LRC.
  LyricsParseResult._withEntries(this.format, Parser parser,
      ParserRuleContext tree, this.diagnostics, this._recordEntries)
      : strategy = LyricsParseStrategy.document,
        _documentParser = parser,
        _documentTree = tree,
        _loadDocument = null;

  /// Metadata and timed lines in source order, including recovered entries.
  late final List<LyricsEntry> entries =
      _recordEntries ?? List.unmodifiable(_readEntries(this));

  Iterable<LyricsMetadata> get metadata => entries.whereType<LyricsMetadata>();

  /// Typed convenience view; raw metadata entries remain unchanged.
  late final LyricsMetadataView metadataView = LyricsMetadataView(metadata);
  Iterable<LyricsLine> get lines => entries.whereType<LyricsLine>();
  Iterable<LyricsTimestamp> get timestamps =>
      lines.expand((line) => line.timestamps);
  Iterable<LyricsTimestamp> get subtimestamps =>
      lines.expand((line) => line.subtimestamps);

  /// Returns occurrences in source order, including those in recovered lines.
  Iterable<ParserRuleContext> contexts(String rule) =>
      _walk(tree).where((node) => parser.ruleNames[node.ruleIndex] == rule);
}

Iterable<ParserRuleContext> _walk(ParserRuleContext node) sync* {
  yield node;
  for (final child in node.children ?? const <ParseTree>[]) {
    if (child is ParserRuleContext) yield* _walk(child);
  }
}

class _Errors extends BaseErrorListener {
  final List<Diagnostic> diagnostics = [];

  @override
  void syntaxError(Recognizer recognizer, Object? offendingSymbol, int? line,
      int charPositionInLine, String msg, RecognitionException? e) {
    diagnostics
        .add(Diagnostic('syntaxError', line ?? 1, charPositionInLine, msg));
  }
}

/// Plain and enhanced LRC can coexist unless [LyricsFormat.normal] is forced.
/// Line numbers start at one and columns at zero, as in ANTLR.
/// The opt-in record-local strategy accelerates normal/enhanced model reads;
/// grammar recovery and field diagnostics stay record-local; ambiguous syntax
/// recovery and requests for the complete tree use the document parser.
LyricsParseResult parseLyrics(String source,
    {LyricsFormat? format,
    LyricsParseScope scope = LyricsParseScope.all,
    LyricsMetadataStrategy metadataStrategy =
        LyricsMetadataStrategy.completeScan,
    LyricsParseStrategy strategy = LyricsParseStrategy.document}) {
  final selected = format ?? LyricsFormat.enhanced;
  if (_subtitleFormat(selected)) {
    return _parseSubtitle(source, selected, scope, metadataStrategy);
  }
  final projection = scope == LyricsParseScope.all
      ? null
      : _selectSource(source, selected, scope, metadataStrategy);
  if (strategy == LyricsParseStrategy.recordLocal) {
    final result = _parseRecords(
        source,
        selected,
        scope,
        projection,
        () => parseLyrics(source,
            format: selected,
            scope: scope,
            metadataStrategy: metadataStrategy));
    if (result != null) return result;
  }
  // Normalize lone CR for ANTLR; projected input already uses LF.
  final input = InputStream.fromString(
      projection?.text ?? source.replaceAll(RegExp(r'\r(?!\n)'), '\n'));
  final errors = _Errors();
  CommonTokenStream tokens(Lexer lexer) {
    lexer.removeErrorListeners();
    lexer.addErrorListener(errors);
    final stream = CommonTokenStream(lexer);
    projection?.restore(stream);
    return stream;
  }

  LyricsParseResult parse(Parser parser, ParserRuleContext Function() root) {
    parser.removeErrorListeners();
    parser.addErrorListener(errors);
    // Word clocks and recovery rules share long prefixes. Use ANTLR's fast
    // prediction first, retrying with full context on a prediction error.
    parser.interpreter!.predictionMode = PredictionMode.SLL;
    var tree = root();
    if (parser.numberOfSyntaxErrors != 0) {
      parser.reset();
      errors.diagnostics.clear();
      parser.interpreter!.predictionMode = PredictionMode.LL;
      tree = root();
    }
    for (final node in _walk(tree)) {
      final name = parser.ruleNames[node.ruleIndex];
      final issue = _messages.containsKey(name)
          ? Diagnostic._at(name, node.start!)
          : _valueIssue(name, node);
      if (issue != null) errors.diagnostics.add(issue);
    }
    return LyricsParseResult._(
        selected, parser, tree, List.unmodifiable(errors.diagnostics));
  }

  ParserRuleContext Function() entry(ParserRuleContext Function() full,
      ParserRuleContext Function() ids, ParserRuleContext Function() lyrics) {
    switch (scope) {
      case LyricsParseScope.all:
        return full;
      case LyricsParseScope.metadataOnly:
        return ids;
      case LyricsParseScope.lyricsOnly:
        return lyrics;
    }
  }

  switch (selected) {
    case LyricsFormat.normal:
      final parser = LRCNormalParser(tokens(LRCNormalLexer(input)));
      return parse(
          parser,
          entry(
              parser.lrcFile, parser.metadataDocument, parser.lyricsDocument));
    case LyricsFormat.enhanced:
      final parser = LRCEnhancedParser(tokens(LRCEnhancedLexer(input)));
      return parse(
          parser,
          entry(
              parser.lrcFile, parser.metadataDocument, parser.lyricsDocument));
    case LyricsFormat.walaoke:
      final parser = WalaokeParser(tokens(WalaokeLexer(input)));
      return parse(
          parser,
          entry(parser.walaokeFile, parser.metadataDocument,
              parser.lyricsDocument));
    case LyricsFormat.qrc:
      final parser = QRCParser(tokens(QRCLexer(input)));
      return parse(
          parser,
          entry(
              parser.qrcFile, parser.metadataDocument, parser.lyricsDocument));
    case LyricsFormat.krc:
      final parser = KRCParser(tokens(KRCLexer(input)));
      return parse(
          parser,
          entry(
              parser.krcFile, parser.metadataDocument, parser.lyricsDocument));
    case LyricsFormat.srt:
    case LyricsFormat.ass:
    case LyricsFormat.webvtt:
      // Subtitle formats are dispatched before projection of LRC records.
      throw StateError('Subtitle format reached the LRC parser');
  }
}

List<Diagnostic> detectAbnormalities(String source, {LyricsFormat? format}) =>
    parseLyrics(source, format: format).diagnostics;
