// Generated from grammars/krc/KRCParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'KRCParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [KRCParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class KRCParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [KRCParser.krcFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitKrcFile(KrcFileContext ctx);

  /// Visit a parse tree produced by [KRCParser.timedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimedLine(TimedLineContext ctx);

  /// Visit a parse tree produced by [KRCParser.word].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWord(WordContext ctx);

  /// Visit a parse tree produced by [KRCParser.untimedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUntimedText(UntimedTextContext ctx);

  /// Visit a parse tree produced by [KRCParser.wordText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWordText(WordTextContext ctx);

  /// Visit a parse tree produced by [KRCParser.timeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeTag(TimeTagContext ctx);

  /// Visit a parse tree produced by [KRCParser.clockFields].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitClockFields(ClockFieldsContext ctx);

  /// Visit a parse tree produced by [KRCParser.wordTime].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWordTime(WordTimeContext ctx);

  /// Visit a parse tree produced by [KRCParser.missingWordClose].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingWordClose(MissingWordCloseContext ctx);

  /// Visit a parse tree produced by [KRCParser.incompleteWordTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteWordTag(IncompleteWordTagContext ctx);

  /// Visit a parse tree produced by [KRCParser.lines].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLines(LinesContext ctx);

  /// Visit a parse tree produced by [KRCParser.line].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLine(LineContext ctx);

  /// Visit a parse tree produced by [KRCParser.entry].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEntry(EntryContext ctx);

  /// Visit a parse tree produced by [KRCParser.idLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdLine(IdLineContext ctx);

  /// Visit a parse tree produced by [KRCParser.idValue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdValue(IdValueContext ctx);

  /// Visit a parse tree produced by [KRCParser.numericAnnotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumericAnnotation(NumericAnnotationContext ctx);

  /// Visit a parse tree produced by [KRCParser.number].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumber(NumberContext ctx);

  /// Visit a parse tree produced by [KRCParser.metadataKey].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataKey(MetadataKeyContext ctx);

  /// Visit a parse tree produced by [KRCParser.annotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitAnnotation(AnnotationContext ctx);

  /// Visit a parse tree produced by [KRCParser.mergedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMergedLine(MergedLineContext ctx);

  /// Visit a parse tree produced by [KRCParser.extraClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitExtraClosingBracket(ExtraClosingBracketContext ctx);

  /// Visit a parse tree produced by [KRCParser.brokenTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitBrokenTag(BrokenTagContext ctx);

  /// Visit a parse tree produced by [KRCParser.missingClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingClosingBracket(MissingClosingBracketContext ctx);

  /// Visit a parse tree produced by [KRCParser.incompleteTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteTag(IncompleteTagContext ctx);

  /// Visit a parse tree produced by [KRCParser.unexpectedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUnexpectedText(UnexpectedTextContext ctx);

  /// Visit a parse tree produced by [KRCParser.document].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitDocument(DocumentContext ctx);

  /// Visit a parse tree produced by [KRCParser.metadataDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataDocument(MetadataDocumentContext ctx);

  /// Visit a parse tree produced by [KRCParser.lyricsDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyricsDocument(LyricsDocumentContext ctx);

  /// Visit a parse tree produced by [KRCParser.skippedClock].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedClock(SkippedClockContext ctx);

  /// Visit a parse tree produced by [KRCParser.skippedId].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedId(SkippedIdContext ctx);
}