// Generated from grammars/qrc/QRCParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'QRCParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [QRCParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class QRCParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [QRCParser.qrcFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitQrcFile(QrcFileContext ctx);

  /// Visit a parse tree produced by [QRCParser.timedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimedLine(TimedLineContext ctx);

  /// Visit a parse tree produced by [QRCParser.word].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWord(WordContext ctx);

  /// Visit a parse tree produced by [QRCParser.untimedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUntimedText(UntimedTextContext ctx);

  /// Visit a parse tree produced by [QRCParser.wordText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWordText(WordTextContext ctx);

  /// Visit a parse tree produced by [QRCParser.timeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeTag(TimeTagContext ctx);

  /// Visit a parse tree produced by [QRCParser.clockFields].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitClockFields(ClockFieldsContext ctx);

  /// Visit a parse tree produced by [QRCParser.wordTime].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWordTime(WordTimeContext ctx);

  /// Visit a parse tree produced by [QRCParser.missingWordClose].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingWordClose(MissingWordCloseContext ctx);

  /// Visit a parse tree produced by [QRCParser.incompleteWordTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteWordTag(IncompleteWordTagContext ctx);

  /// Visit a parse tree produced by [QRCParser.lines].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLines(LinesContext ctx);

  /// Visit a parse tree produced by [QRCParser.line].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLine(LineContext ctx);

  /// Visit a parse tree produced by [QRCParser.entry].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEntry(EntryContext ctx);

  /// Visit a parse tree produced by [QRCParser.idLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdLine(IdLineContext ctx);

  /// Visit a parse tree produced by [QRCParser.idValue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdValue(IdValueContext ctx);

  /// Visit a parse tree produced by [QRCParser.numericAnnotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumericAnnotation(NumericAnnotationContext ctx);

  /// Visit a parse tree produced by [QRCParser.number].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumber(NumberContext ctx);

  /// Visit a parse tree produced by [QRCParser.metadataKey].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataKey(MetadataKeyContext ctx);

  /// Visit a parse tree produced by [QRCParser.annotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitAnnotation(AnnotationContext ctx);

  /// Visit a parse tree produced by [QRCParser.mergedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMergedLine(MergedLineContext ctx);

  /// Visit a parse tree produced by [QRCParser.extraClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitExtraClosingBracket(ExtraClosingBracketContext ctx);

  /// Visit a parse tree produced by [QRCParser.brokenTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitBrokenTag(BrokenTagContext ctx);

  /// Visit a parse tree produced by [QRCParser.missingClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingClosingBracket(MissingClosingBracketContext ctx);

  /// Visit a parse tree produced by [QRCParser.incompleteTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteTag(IncompleteTagContext ctx);

  /// Visit a parse tree produced by [QRCParser.unexpectedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUnexpectedText(UnexpectedTextContext ctx);

  /// Visit a parse tree produced by [QRCParser.document].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitDocument(DocumentContext ctx);

  /// Visit a parse tree produced by [QRCParser.metadataDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataDocument(MetadataDocumentContext ctx);

  /// Visit a parse tree produced by [QRCParser.lyricsDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyricsDocument(LyricsDocumentContext ctx);

  /// Visit a parse tree produced by [QRCParser.skippedClock].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedClock(SkippedClockContext ctx);

  /// Visit a parse tree produced by [QRCParser.skippedId].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedId(SkippedIdContext ctx);
}