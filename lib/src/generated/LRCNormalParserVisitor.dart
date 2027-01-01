// Generated from grammars/lrc/LRCNormalParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'LRCNormalParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [LRCNormalParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class LRCNormalParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [LRCNormalParser.lrcFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLrcFile(LrcFileContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.idSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdSection(IdSectionContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.timeSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeSection(TimeSectionContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.timedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimedLine(TimedLineContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.emptyContentTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEmptyContentTimeLine(EmptyContentTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.lineLevelTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineLevelTimeLine(LineLevelTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.timeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeTag(TimeTagContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.clockFields].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitClockFields(ClockFieldsContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.lyrics1].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics1(Lyrics1Context ctx);

  /// Visit a parse tree produced by [LRCNormalParser.lyrics2].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics2(Lyrics2Context ctx);

  /// Visit a parse tree produced by [LRCNormalParser.lineText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineText(LineTextContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.lyrics].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics(LyricsContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.lines].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLines(LinesContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.line].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLine(LineContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.entry].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEntry(EntryContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.idLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdLine(IdLineContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.idValue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdValue(IdValueContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.numericAnnotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumericAnnotation(NumericAnnotationContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.number].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumber(NumberContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.metadataKey].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataKey(MetadataKeyContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.annotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitAnnotation(AnnotationContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.mergedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMergedLine(MergedLineContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.extraClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitExtraClosingBracket(ExtraClosingBracketContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.brokenTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitBrokenTag(BrokenTagContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.missingClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingClosingBracket(MissingClosingBracketContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.incompleteTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteTag(IncompleteTagContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.unexpectedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUnexpectedText(UnexpectedTextContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.document].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitDocument(DocumentContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.metadataDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataDocument(MetadataDocumentContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.lyricsDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyricsDocument(LyricsDocumentContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.skippedClock].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedClock(SkippedClockContext ctx);

  /// Visit a parse tree produced by [LRCNormalParser.skippedId].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedId(SkippedIdContext ctx);
}