// Generated from grammars/srt/SrtParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'SrtParserVisitor.dart';
import 'SrtParserBaseVisitor.dart';
const int RULE_srtFile = 0, RULE_separator = 1, RULE_cue = 2, RULE_textLine = 3;
class SrtParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_BOM = 1, TOKEN_NEWLINE = 2, TOKEN_INDEX_LINE = 3,
                   TOKEN_TIMING_LINE = 4, TOKEN_TEXT_LINE = 5;

  @override
  final List<String> ruleNames = [
    'srtFile', 'separator', 'cue', 'textLine'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "'\\uFEFF'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "BOM", "NEWLINE", "INDEX_LINE", "TIMING_LINE", "TEXT_LINE"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'SrtParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  SrtParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  SrtFileContext srtFile() {
    dynamic _localctx = SrtFileContext(context, state);
    enterRule(_localctx, 0, RULE_srtFile);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 9;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_BOM) {
        state = 8;
        match(TOKEN_BOM);
      }

      state = 14;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 11;
        match(TOKEN_NEWLINE);
        state = 16;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 32;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_INDEX_LINE) {
        state = 17;
        cue();
        state = 23;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 18;
            separator();
            state = 19;
            cue();
          }
          state = 25;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
        }
        state = 29;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        while (_la == TOKEN_NEWLINE) {
          state = 26;
          match(TOKEN_NEWLINE);
          state = 31;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
        }
      }

      state = 34;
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
      state = 36;
      match(TOKEN_NEWLINE);
      state = 38;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      do {
        state = 37;
        match(TOKEN_NEWLINE);
        state = 40;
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

  CueContext cue() {
    dynamic _localctx = CueContext(context, state);
    enterRule(_localctx, 4, RULE_cue);
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 42;
      match(TOKEN_INDEX_LINE);
      state = 43;
      match(TOKEN_NEWLINE);
      state = 44;
      match(TOKEN_TIMING_LINE);
      state = 49;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 45;
          match(TOKEN_NEWLINE);
          state = 46;
          textLine();
        }
        state = 51;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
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
    enterRule(_localctx, 6, RULE_textLine);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 52;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_INDEX_LINE || _la == TOKEN_TEXT_LINE)) {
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
      4,1,5,55,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,1,0,3,0,10,8,0,1,0,5,0,13,
      8,0,10,0,12,0,16,9,0,1,0,1,0,1,0,1,0,5,0,22,8,0,10,0,12,0,25,9,0,1,
      0,5,0,28,8,0,10,0,12,0,31,9,0,3,0,33,8,0,1,0,1,0,1,1,1,1,4,1,39,8,
      1,11,1,12,1,40,1,2,1,2,1,2,1,2,1,2,5,2,48,8,2,10,2,12,2,51,9,2,1,3,
      1,3,1,3,0,0,4,0,2,4,6,0,1,2,0,3,3,5,5,57,0,9,1,0,0,0,2,36,1,0,0,0,
      4,42,1,0,0,0,6,52,1,0,0,0,8,10,5,1,0,0,9,8,1,0,0,0,9,10,1,0,0,0,10,
      14,1,0,0,0,11,13,5,2,0,0,12,11,1,0,0,0,13,16,1,0,0,0,14,12,1,0,0,0,
      14,15,1,0,0,0,15,32,1,0,0,0,16,14,1,0,0,0,17,23,3,4,2,0,18,19,3,2,
      1,0,19,20,3,4,2,0,20,22,1,0,0,0,21,18,1,0,0,0,22,25,1,0,0,0,23,21,
      1,0,0,0,23,24,1,0,0,0,24,29,1,0,0,0,25,23,1,0,0,0,26,28,5,2,0,0,27,
      26,1,0,0,0,28,31,1,0,0,0,29,27,1,0,0,0,29,30,1,0,0,0,30,33,1,0,0,0,
      31,29,1,0,0,0,32,17,1,0,0,0,32,33,1,0,0,0,33,34,1,0,0,0,34,35,5,0,
      0,1,35,1,1,0,0,0,36,38,5,2,0,0,37,39,5,2,0,0,38,37,1,0,0,0,39,40,1,
      0,0,0,40,38,1,0,0,0,40,41,1,0,0,0,41,3,1,0,0,0,42,43,5,3,0,0,43,44,
      5,2,0,0,44,49,5,4,0,0,45,46,5,2,0,0,46,48,3,6,3,0,47,45,1,0,0,0,48,
      51,1,0,0,0,49,47,1,0,0,0,49,50,1,0,0,0,50,5,1,0,0,0,51,49,1,0,0,0,
      52,53,7,0,0,0,53,7,1,0,0,0,7,9,14,23,29,32,40,49
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class SrtFileContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(SrtParser.TOKEN_EOF, 0);
  TerminalNode? BOM() => getToken(SrtParser.TOKEN_BOM, 0);
  List<TerminalNode> NEWLINEs() => getTokens(SrtParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(SrtParser.TOKEN_NEWLINE, i);
  List<CueContext> cues() => getRuleContexts<CueContext>();
  CueContext? cue(int i) => getRuleContext<CueContext>(i);
  List<SeparatorContext> separators() => getRuleContexts<SeparatorContext>();
  SeparatorContext? separator(int i) => getRuleContext<SeparatorContext>(i);
  SrtFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_srtFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is SrtParserVisitor<T>) {
     return visitor.visitSrtFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SeparatorContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(SrtParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(SrtParser.TOKEN_NEWLINE, i);
  SeparatorContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_separator;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is SrtParserVisitor<T>) {
     return visitor.visitSeparator(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class CueContext extends ParserRuleContext {
  TerminalNode? INDEX_LINE() => getToken(SrtParser.TOKEN_INDEX_LINE, 0);
  List<TerminalNode> NEWLINEs() => getTokens(SrtParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(SrtParser.TOKEN_NEWLINE, i);
  TerminalNode? TIMING_LINE() => getToken(SrtParser.TOKEN_TIMING_LINE, 0);
  List<TextLineContext> textLines() => getRuleContexts<TextLineContext>();
  TextLineContext? textLine(int i) => getRuleContext<TextLineContext>(i);
  CueContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_cue;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is SrtParserVisitor<T>) {
     return visitor.visitCue(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TextLineContext extends ParserRuleContext {
  TerminalNode? TEXT_LINE() => getToken(SrtParser.TOKEN_TEXT_LINE, 0);
  TerminalNode? INDEX_LINE() => getToken(SrtParser.TOKEN_INDEX_LINE, 0);
  TextLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_textLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is SrtParserVisitor<T>) {
     return visitor.visitTextLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
