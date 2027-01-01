// Generated from grammars/vtt/VttParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'VttParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [VttParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class VttParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [VttParser.vttFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitVttFile(VttFileContext ctx);

  /// Visit a parse tree produced by [VttParser.separator].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitSeparator(SeparatorContext ctx);

  /// Visit a parse tree produced by [VttParser.headerLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitHeaderLine(HeaderLineContext ctx);

  /// Visit a parse tree produced by [VttParser.block].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitBlock(BlockContext ctx);

  /// Visit a parse tree produced by [VttParser.cue].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitCue(CueContext ctx);

  /// Visit a parse tree produced by [VttParser.identifierLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitIdentifierLine(IdentifierLineContext ctx);

  /// Visit a parse tree produced by [VttParser.otherBlock].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitOtherBlock(OtherBlockContext ctx);

  /// Visit a parse tree produced by [VttParser.textLine].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitTextLine(TextLineContext ctx);
}
