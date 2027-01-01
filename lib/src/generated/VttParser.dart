// Generated from grammars/vtt/VttParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'VttParserVisitor.dart';
import 'VttParserBaseVisitor.dart';
const int RULE_vttFile = 0, RULE_separator = 1, RULE_headerLine = 2, RULE_block = 3,
          RULE_cue = 4, RULE_identifierLine = 5, RULE_otherBlock = 6, RULE_textLine = 7;
class VttParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_BOM = 1, TOKEN_NEWLINE = 2, TOKEN_WEBVTT_LINE = 3,
                   TOKEN_NOTE_LINE = 4, TOKEN_STYLE_LINE = 5, TOKEN_REGION_LINE = 6,
                   TOKEN_TIMING_LINE = 7, TOKEN_TEXT_LINE = 8;

  @override
  final List<String> ruleNames = [
    'vttFile', 'separator', 'headerLine', 'block', 'cue', 'identifierLine',
    'otherBlock', 'textLine'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "'\\uFEFF'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "BOM", "NEWLINE", "WEBVTT_LINE", "NOTE_LINE", "STYLE_LINE",
      "REGION_LINE", "TIMING_LINE", "TEXT_LINE"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'VttParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  VttParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  VttFileContext vttFile() {
    dynamic _localctx = VttFileContext(context, state);
    enterRule(_localctx, 0, RULE_vttFile);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 17;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_BOM) {
        state = 16;
        match(TOKEN_BOM);
      }

      state = 19;
      match(TOKEN_WEBVTT_LINE);
      state = 24;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 20;
          match(TOKEN_NEWLINE);
          state = 21;
          headerLine();
        }
        state = 26;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      }
      state = 37;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 3, context)) {
      case 1:
        state = 27;
        separator();
        state = 28;
        block();
        state = 34;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 29;
            separator();
            state = 30;
            block();
          }
          state = 36;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
        }
        break;
      }
      state = 42;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 39;
        match(TOKEN_NEWLINE);
        state = 44;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 45;
      match(TOKEN_EOF);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  SeparatorContext separator() {
    dynamic _localctx = SeparatorContext(context, state);
    enterRule(_localctx, 2, RULE_separator);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 47;
      match(TOKEN_NEWLINE);
      state = 49;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      do {
        state = 48;
        match(TOKEN_NEWLINE);
        state = 51;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      } while (_la == TOKEN_NEWLINE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  HeaderLineContext headerLine() {
    dynamic _localctx = HeaderLineContext(context, state);
    enterRule(_localctx, 4, RULE_headerLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 53;
      match(TOKEN_TEXT_LINE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  BlockContext block() {
    dynamic _localctx = BlockContext(context, state);
    enterRule(_localctx, 6, RULE_block);
    try {
      state = 57;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_TIMING_LINE:
      case TOKEN_TEXT_LINE:
        enterOuterAlt(_localctx, 1);
        state = 55;
        cue();
        break;
      case TOKEN_NOTE_LINE:
      case TOKEN_STYLE_LINE:
      case TOKEN_REGION_LINE:
        enterOuterAlt(_localctx, 2);
        state = 56;
        otherBlock();
        break;
      default:
        throw NoViableAltException(this);
      }
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  CueContext cue() {
    dynamic _localctx = CueContext(context, state);
    enterRule(_localctx, 8, RULE_cue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 60;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_TEXT_LINE) {
        state = 59;
        identifierLine();
      }

      state = 62;
      match(TOKEN_TIMING_LINE);
      state = 67;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 8, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 63;
          match(TOKEN_NEWLINE);
          state = 64;
          textLine();
        }
        state = 69;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 8, context);
      }
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  IdentifierLineContext identifierLine() {
    dynamic _localctx = IdentifierLineContext(context, state);
    enterRule(_localctx, 10, RULE_identifierLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 70;
      match(TOKEN_TEXT_LINE);
      state = 71;
      match(TOKEN_NEWLINE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  OtherBlockContext otherBlock() {
    dynamic _localctx = OtherBlockContext(context, state);
    enterRule(_localctx, 12, RULE_otherBlock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 73;
      _la = tokenStream.LA(1)!;
      if (!((((_la) & ~0x3f) == 0 && ((1 << _la) & 112) != 0))) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 78;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 74;
          match(TOKEN_NEWLINE);
          state = 75;
          textLine();
        }
        state = 80;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
      }
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  TextLineContext textLine() {
    dynamic _localctx = TextLineContext(context, state);
    enterRule(_localctx, 14, RULE_textLine);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 81;
      _la = tokenStream.LA(1)!;
      if (!((((_la) & ~0x3f) == 0 && ((1 << _la) & 376) != 0))) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  static const List<int> _serializedATN = [
      4,1,8,84,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,2,
      7,7,7,1,0,3,0,18,8,0,1,0,1,0,1,0,5,0,23,8,0,10,0,12,0,26,9,0,1,0,1,
      0,1,0,1,0,1,0,5,0,33,8,0,10,0,12,0,36,9,0,3,0,38,8,0,1,0,5,0,41,8,
      0,10,0,12,0,44,9,0,1,0,1,0,1,1,1,1,4,1,50,8,1,11,1,12,1,51,1,2,1,2,
      1,3,1,3,3,3,58,8,3,1,4,3,4,61,8,4,1,4,1,4,1,4,5,4,66,8,4,10,4,12,4,
      69,9,4,1,5,1,5,1,5,1,6,1,6,1,6,5,6,77,8,6,10,6,12,6,80,9,6,1,7,1,7,
      1,7,0,0,8,0,2,4,6,8,10,12,14,0,2,1,0,4,6,2,0,3,6,8,8,85,0,17,1,0,0,
      0,2,47,1,0,0,0,4,53,1,0,0,0,6,57,1,0,0,0,8,60,1,0,0,0,10,70,1,0,0,
      0,12,73,1,0,0,0,14,81,1,0,0,0,16,18,5,1,0,0,17,16,1,0,0,0,17,18,1,
      0,0,0,18,19,1,0,0,0,19,24,5,3,0,0,20,21,5,2,0,0,21,23,3,4,2,0,22,20,
      1,0,0,0,23,26,1,0,0,0,24,22,1,0,0,0,24,25,1,0,0,0,25,37,1,0,0,0,26,
      24,1,0,0,0,27,28,3,2,1,0,28,34,3,6,3,0,29,30,3,2,1,0,30,31,3,6,3,0,
      31,33,1,0,0,0,32,29,1,0,0,0,33,36,1,0,0,0,34,32,1,0,0,0,34,35,1,0,
      0,0,35,38,1,0,0,0,36,34,1,0,0,0,37,27,1,0,0,0,37,38,1,0,0,0,38,42,
      1,0,0,0,39,41,5,2,0,0,40,39,1,0,0,0,41,44,1,0,0,0,42,40,1,0,0,0,42,
      43,1,0,0,0,43,45,1,0,0,0,44,42,1,0,0,0,45,46,5,0,0,1,46,1,1,0,0,0,
      47,49,5,2,0,0,48,50,5,2,0,0,49,48,1,0,0,0,50,51,1,0,0,0,51,49,1,0,
      0,0,51,52,1,0,0,0,52,3,1,0,0,0,53,54,5,8,0,0,54,5,1,0,0,0,55,58,3,
      8,4,0,56,58,3,12,6,0,57,55,1,0,0,0,57,56,1,0,0,0,58,7,1,0,0,0,59,61,
      3,10,5,0,60,59,1,0,0,0,60,61,1,0,0,0,61,62,1,0,0,0,62,67,5,7,0,0,63,
      64,5,2,0,0,64,66,3,14,7,0,65,63,1,0,0,0,66,69,1,0,0,0,67,65,1,0,0,
      0,67,68,1,0,0,0,68,9,1,0,0,0,69,67,1,0,0,0,70,71,5,8,0,0,71,72,5,2,
      0,0,72,11,1,0,0,0,73,78,7,0,0,0,74,75,5,2,0,0,75,77,3,14,7,0,76,74,
      1,0,0,0,77,80,1,0,0,0,78,76,1,0,0,0,78,79,1,0,0,0,79,13,1,0,0,0,80,
      78,1,0,0,0,81,82,7,1,0,0,82,15,1,0,0,0,10,17,24,34,37,42,51,57,60,
      67,78
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class VttFileContext extends ParserRuleContext {
  TerminalNode? WEBVTT_LINE() => getToken(VttParser.TOKEN_WEBVTT_LINE, 0);
  TerminalNode? EOF() => getToken(VttParser.TOKEN_EOF, 0);
  TerminalNode? BOM() => getToken(VttParser.TOKEN_BOM, 0);
  List<TerminalNode> NEWLINEs() => getTokens(VttParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(VttParser.TOKEN_NEWLINE, i);
  List<HeaderLineContext> headerLines() => getRuleContexts<HeaderLineContext>();
  HeaderLineContext? headerLine(int i) => getRuleContext<HeaderLineContext>(i);
  List<SeparatorContext> separators() => getRuleContexts<SeparatorContext>();
  SeparatorContext? separator(int i) => getRuleContext<SeparatorContext>(i);
  List<BlockContext> blocks() => getRuleContexts<BlockContext>();
  BlockContext? block(int i) => getRuleContext<BlockContext>(i);
  VttFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_vttFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitVttFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SeparatorContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(VttParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(VttParser.TOKEN_NEWLINE, i);
  SeparatorContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_separator;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitSeparator(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class HeaderLineContext extends ParserRuleContext {
  TerminalNode? TEXT_LINE() => getToken(VttParser.TOKEN_TEXT_LINE, 0);
  HeaderLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_headerLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitHeaderLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class BlockContext extends ParserRuleContext {
  CueContext? cue() => getRuleContext<CueContext>(0);
  OtherBlockContext? otherBlock() => getRuleContext<OtherBlockContext>(0);
  BlockContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_block;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitBlock(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class CueContext extends ParserRuleContext {
  TerminalNode? TIMING_LINE() => getToken(VttParser.TOKEN_TIMING_LINE, 0);
  IdentifierLineContext? identifierLine() => getRuleContext<IdentifierLineContext>(0);
  List<TerminalNode> NEWLINEs() => getTokens(VttParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(VttParser.TOKEN_NEWLINE, i);
  List<TextLineContext> textLines() => getRuleContexts<TextLineContext>();
  TextLineContext? textLine(int i) => getRuleContext<TextLineContext>(i);
  CueContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_cue;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitCue(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdentifierLineContext extends ParserRuleContext {
  TerminalNode? TEXT_LINE() => getToken(VttParser.TOKEN_TEXT_LINE, 0);
  TerminalNode? NEWLINE() => getToken(VttParser.TOKEN_NEWLINE, 0);
  IdentifierLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_identifierLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitIdentifierLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class OtherBlockContext extends ParserRuleContext {
  TerminalNode? NOTE_LINE() => getToken(VttParser.TOKEN_NOTE_LINE, 0);
  TerminalNode? STYLE_LINE() => getToken(VttParser.TOKEN_STYLE_LINE, 0);
  TerminalNode? REGION_LINE() => getToken(VttParser.TOKEN_REGION_LINE, 0);
  List<TerminalNode> NEWLINEs() => getTokens(VttParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(VttParser.TOKEN_NEWLINE, i);
  List<TextLineContext> textLines() => getRuleContexts<TextLineContext>();
  TextLineContext? textLine(int i) => getRuleContext<TextLineContext>(i);
  OtherBlockContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_otherBlock;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitOtherBlock(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TextLineContext extends ParserRuleContext {
  TerminalNode? TEXT_LINE() => getToken(VttParser.TOKEN_TEXT_LINE, 0);
  TerminalNode? WEBVTT_LINE() => getToken(VttParser.TOKEN_WEBVTT_LINE, 0);
  TerminalNode? NOTE_LINE() => getToken(VttParser.TOKEN_NOTE_LINE, 0);
  TerminalNode? STYLE_LINE() => getToken(VttParser.TOKEN_STYLE_LINE, 0);
  TerminalNode? REGION_LINE() => getToken(VttParser.TOKEN_REGION_LINE, 0);
  TextLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_textLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is VttParserVisitor<T>) {
     return visitor.visitTextLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
