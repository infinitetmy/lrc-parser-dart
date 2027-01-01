// Generated from grammars/lrc/LRCEnhancedParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'LRCEnhancedParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [LRCEnhancedParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class LRCEnhancedParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [LRCEnhancedParser.timedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimedLine(TimedLineContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.wordLevelTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWordLevelTimeLine(WordLevelTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.repeatedTimeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitRepeatedTimeTag(RepeatedTimeTagContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.subtimeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSubtimeTag(SubtimeTagContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lyrics].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics(LyricsContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.missingWordClose].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingWordClose(MissingWordCloseContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.incompleteWordTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteWordTag(IncompleteWordTagContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lrcFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLrcFile(LrcFileContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.idSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdSection(IdSectionContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.timeSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeSection(TimeSectionContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.emptyContentTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEmptyContentTimeLine(EmptyContentTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lineLevelTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineLevelTimeLine(LineLevelTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.timeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeTag(TimeTagContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.clockFields].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitClockFields(ClockFieldsContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lyrics1].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics1(Lyrics1Context ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lyrics2].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics2(Lyrics2Context ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lineText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineText(LineTextContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lines].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLines(LinesContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.line].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLine(LineContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.entry].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEntry(EntryContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.idLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdLine(IdLineContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.idValue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdValue(IdValueContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.numericAnnotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumericAnnotation(NumericAnnotationContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.number].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumber(NumberContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.metadataKey].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataKey(MetadataKeyContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.annotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitAnnotation(AnnotationContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.mergedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMergedLine(MergedLineContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.extraClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitExtraClosingBracket(ExtraClosingBracketContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.brokenTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitBrokenTag(BrokenTagContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.missingClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingClosingBracket(MissingClosingBracketContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.incompleteTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteTag(IncompleteTagContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.unexpectedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUnexpectedText(UnexpectedTextContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.document].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitDocument(DocumentContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.metadataDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataDocument(MetadataDocumentContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.lyricsDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyricsDocument(LyricsDocumentContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.skippedClock].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedClock(SkippedClockContext ctx);

  /// Visit a parse tree produced by [LRCEnhancedParser.skippedId].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedId(SkippedIdContext ctx);
}