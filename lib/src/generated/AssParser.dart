// Generated from grammars/ass/AssParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'AssParserVisitor.dart';
import 'AssParserBaseVisitor.dart';
const int RULE_assFile = 0, RULE_record = 1;
class AssParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_BOM = 1, TOKEN_NEWLINE = 2, TOKEN_SECTION_LINE = 3,
                   TOKEN_FORMAT_LINE = 4, TOKEN_DIALOGUE_LINE = 5, TOKEN_COMMENT_LINE = 6,
                   TOKEN_SEMICOLON_LINE = 7, TOKEN_PROPERTY_LINE = 8, TOKEN_OTHER_LINE = 9;

  @override
  final List<String> ruleNames = [
    'assFile', 'record'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "'\\uFEFF'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "BOM", "NEWLINE", "SECTION_LINE", "FORMAT_LINE", "DIALOGUE_LINE",
      "COMMENT_LINE", "SEMICOLON_LINE", "PROPERTY_LINE", "OTHER_LINE"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'AssParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  AssParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  AssFileContext assFile() {
    dynamic _localctx = AssFileContext(context, state);
    enterRule(_localctx, 0, RULE_assFile);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 5;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_BOM) {
        state = 4;
        match(TOKEN_BOM);
      }

      state = 13;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 8;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 1016) != 0)) {
            state = 7;
            record();
          }

          state = 10;
          match(TOKEN_NEWLINE);
        }
        state = 15;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      }
      state = 17;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 1016) != 0)) {
        state = 16;
        record();
      }

      state = 19;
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

  RecordContext record() {
    dynamic _localctx = RecordContext(context, state);
    enterRule(_localctx, 2, RULE_record);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 21;
      _la = tokenStream.LA(1)!;
      if (!((((_la) & ~0x3f) == 0 && ((1 << _la) & 1016) != 0))) {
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
      4,1,9,24,2,0,7,0,2,1,7,1,1,0,3,0,6,8,0,1,0,3,0,9,8,0,1,0,5,0,12,8,
      0,10,0,12,0,15,9,0,1,0,3,0,18,8,0,1,0,1,0,1,1,1,1,1,1,0,0,2,0,2,0,
      1,1,0,3,9,25,0,5,1,0,0,0,2,21,1,0,0,0,4,6,5,1,0,0,5,4,1,0,0,0,5,6,
      1,0,0,0,6,13,1,0,0,0,7,9,3,2,1,0,8,7,1,0,0,0,8,9,1,0,0,0,9,10,1,0,
      0,0,10,12,5,2,0,0,11,8,1,0,0,0,12,15,1,0,0,0,13,11,1,0,0,0,13,14,1,
      0,0,0,14,17,1,0,0,0,15,13,1,0,0,0,16,18,3,2,1,0,17,16,1,0,0,0,17,18,
      1,0,0,0,18,19,1,0,0,0,19,20,5,0,0,1,20,1,1,0,0,0,21,22,7,0,0,0,22,
      3,1,0,0,0,4,5,8,13,17
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class AssFileContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(AssParser.TOKEN_EOF, 0);
  TerminalNode? BOM() => getToken(AssParser.TOKEN_BOM, 0);
  List<TerminalNode> NEWLINEs() => getTokens(AssParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(AssParser.TOKEN_NEWLINE, i);
  List<RecordContext> records() => getRuleContexts<RecordContext>();
  RecordContext? record(int i) => getRuleContext<RecordContext>(i);
  AssFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_assFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is AssParserVisitor<T>) {
     return visitor.visitAssFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class RecordContext extends ParserRuleContext {
  TerminalNode? SECTION_LINE() => getToken(AssParser.TOKEN_SECTION_LINE, 0);
  TerminalNode? FORMAT_LINE() => getToken(AssParser.TOKEN_FORMAT_LINE, 0);
  TerminalNode? DIALOGUE_LINE() => getToken(AssParser.TOKEN_DIALOGUE_LINE, 0);
  TerminalNode? COMMENT_LINE() => getToken(AssParser.TOKEN_COMMENT_LINE, 0);
  TerminalNode? SEMICOLON_LINE() => getToken(AssParser.TOKEN_SEMICOLON_LINE, 0);
  TerminalNode? PROPERTY_LINE() => getToken(AssParser.TOKEN_PROPERTY_LINE, 0);
  TerminalNode? OTHER_LINE() => getToken(AssParser.TOKEN_OTHER_LINE, 0);
  RecordContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_record;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is AssParserVisitor<T>) {
     return visitor.visitRecord(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
