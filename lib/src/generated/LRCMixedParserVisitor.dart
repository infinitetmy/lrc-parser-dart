// Generated from grammars/lrc/LRCMixedParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'LRCMixedParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [LRCMixedParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class LRCMixedParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [LRCMixedParser.timedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimedLine(TimedLineContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.wordLevelTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWordLevelTimeLine(WordLevelTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.repeatedTimeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitRepeatedTimeTag(RepeatedTimeTagContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.subtimeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSubtimeTag(SubtimeTagContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lyrics].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics(LyricsContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.missingWordClose].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingWordClose(MissingWordCloseContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.incompleteWordTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteWordTag(IncompleteWordTagContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lrcFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLrcFile(LrcFileContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.idSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdSection(IdSectionContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.timeSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeSection(TimeSectionContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.emptyContentTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEmptyContentTimeLine(EmptyContentTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lineLevelTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineLevelTimeLine(LineLevelTimeLineContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.timeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeTag(TimeTagContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.clockFields].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitClockFields(ClockFieldsContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lyrics1].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics1(Lyrics1Context ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lyrics2].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics2(Lyrics2Context ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lineText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineText(LineTextContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lines].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLines(LinesContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.line].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLine(LineContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.entry].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEntry(EntryContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.idLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdLine(IdLineContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.idValue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdValue(IdValueContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.numericAnnotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumericAnnotation(NumericAnnotationContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.number].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumber(NumberContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.metadataKey].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataKey(MetadataKeyContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.annotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitAnnotation(AnnotationContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.mergedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMergedLine(MergedLineContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.extraClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitExtraClosingBracket(ExtraClosingBracketContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.brokenTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitBrokenTag(BrokenTagContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.missingClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingClosingBracket(MissingClosingBracketContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.incompleteTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteTag(IncompleteTagContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.unexpectedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUnexpectedText(UnexpectedTextContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.document].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitDocument(DocumentContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.metadataDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataDocument(MetadataDocumentContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.lyricsDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyricsDocument(LyricsDocumentContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.skippedClock].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedClock(SkippedClockContext ctx);

  /// Visit a parse tree produced by [LRCMixedParser.skippedId].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedId(SkippedIdContext ctx);
}