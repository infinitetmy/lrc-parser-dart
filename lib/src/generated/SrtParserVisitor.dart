// Generated from grammars/srt/SrtParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'SrtParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [SrtParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class SrtParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [SrtParser.srtFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSrtFile(SrtFileContext ctx);

  /// Visit a parse tree produced by [SrtParser.separator].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSeparator(SeparatorContext ctx);

  /// Visit a parse tree produced by [SrtParser.cue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitCue(CueContext ctx);

  /// Visit a parse tree produced by [SrtParser.textLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTextLine(TextLineContext ctx);
}
