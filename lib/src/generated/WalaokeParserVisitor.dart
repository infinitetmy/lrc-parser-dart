// Generated from grammars/walaoke/WalaokeParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'WalaokeParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [WalaokeParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class WalaokeParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [WalaokeParser.walaokeFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitWalaokeFile(WalaokeFileContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.lineLevelTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineLevelTimeLine(LineLevelTimeLineContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.singer].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSinger(SingerContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.voiceMetadataKey].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitVoiceMetadataKey(VoiceMetadataKeyContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.idLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdLine(IdLineContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.missingClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMissingClosingBracket(MissingClosingBracketContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.skippedId].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedId(SkippedIdContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.lrcFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLrcFile(LrcFileContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.idSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdSection(IdSectionContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.timeSection].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeSection(TimeSectionContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.timedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimedLine(TimedLineContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.emptyContentTimeLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEmptyContentTimeLine(EmptyContentTimeLineContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.timeTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTimeTag(TimeTagContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.clockFields].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitClockFields(ClockFieldsContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.lyrics1].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics1(Lyrics1Context ctx);

  /// Visit a parse tree produced by [WalaokeParser.lyrics2].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics2(Lyrics2Context ctx);

  /// Visit a parse tree produced by [WalaokeParser.lineText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLineText(LineTextContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.lyrics].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyrics(LyricsContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.lines].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLines(LinesContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.line].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLine(LineContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.entry].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitEntry(EntryContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.idValue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdValue(IdValueContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.numericAnnotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumericAnnotation(NumericAnnotationContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.number].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitNumber(NumberContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.metadataKey].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataKey(MetadataKeyContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.annotation].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitAnnotation(AnnotationContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.mergedLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMergedLine(MergedLineContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.extraClosingBracket].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitExtraClosingBracket(ExtraClosingBracketContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.brokenTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitBrokenTag(BrokenTagContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.incompleteTag].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIncompleteTag(IncompleteTagContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.unexpectedText].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitUnexpectedText(UnexpectedTextContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.document].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitDocument(DocumentContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.metadataDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitMetadataDocument(MetadataDocumentContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.lyricsDocument].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitLyricsDocument(LyricsDocumentContext ctx);

  /// Visit a parse tree produced by [WalaokeParser.skippedClock].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSkippedClock(SkippedClockContext ctx);
}