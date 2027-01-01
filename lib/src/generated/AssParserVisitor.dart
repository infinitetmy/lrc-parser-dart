// Generated from grammars/ass/AssParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'AssParser.dart';

/// This abstract class defines a complete generic visitor for a parse tree
/// produced by [AssParser].
///
/// [T] is the eturn type of the visit operation. Use `void` for
/// operations with no return type.
abstract class AssParserVisitor<T> extends ParseTreeVisitor<T> {
  /// Visit a parse tree produced by [AssParser.assFile].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitAssFile(AssFileContext ctx);

  /// Visit a parse tree produced by [AssParser.record].
  /// [ctx] the parse tree.
  /// Return the visitor result.
  T? visitRecord(RecordContext ctx);
}
