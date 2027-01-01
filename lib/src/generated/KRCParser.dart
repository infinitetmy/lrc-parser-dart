// Generated from grammars/krc/KRCParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'KRCParserVisitor.dart';
import 'KRCParserBaseVisitor.dart';
const int RULE_krcFile = 0, RULE_timedLine = 1, RULE_word = 2, RULE_untimedText = 3,
          RULE_wordText = 4, RULE_timeTag = 5, RULE_clockFields = 6, RULE_wordTime = 7,
          RULE_missingWordClose = 8, RULE_incompleteWordTag = 9, RULE_lines = 10,
          RULE_line = 11, RULE_entry = 12, RULE_idLine = 13, RULE_idValue = 14,
          RULE_numericAnnotation = 15, RULE_number = 16, RULE_annotation = 17,
          RULE_mergedLine = 18, RULE_extraClosingBracket = 19, RULE_brokenTag = 20,
          RULE_missingClosingBracket = 21, RULE_incompleteTag = 22, RULE_unexpectedText = 23;
class KRCParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_COMMA = 1, TOKEN_WORD_TIME = 2, TOKEN_UNCLOSED_WORD = 3,
                   TOKEN_PARTIAL_WORD = 4, TOKEN_BOM = 5, TOKEN_NEWLINE = 6,
                   TOKEN_SPACE = 7, TOKEN_TAG_OPEN = 8, TOKEN_TAG_CLOSE = 9,
                   TOKEN_COLON = 10, TOKEN_DOT = 11, TOKEN_DIGIT = 12, TOKEN_TIME_NUM = 13,
                   TOKEN_ID_KEY = 14, TOKEN_LYRICS_TEXT = 15;

  @override
  final List<String> ruleNames = [
    'krcFile', 'timedLine', 'word', 'untimedText', 'wordText', 'timeTag',
    'clockFields', 'wordTime', 'missingWordClose', 'incompleteWordTag',
    'lines', 'line', 'entry', 'idLine', 'idValue', 'numericAnnotation',
    'number', 'annotation', 'mergedLine', 'extraClosingBracket', 'brokenTag',
    'missingClosingBracket', 'incompleteTag', 'unexpectedText'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "','", null, null, null, "'\\uFEFF'", null, null, "'['", "']'",
      "':'", "'.'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "COMMA", "WORD_TIME", "UNCLOSED_WORD", "PARTIAL_WORD", "BOM",
      "NEWLINE", "SPACE", "TAG_OPEN", "TAG_CLOSE", "COLON", "DOT", "DIGIT",
      "TIME_NUM", "ID_KEY", "LYRICS_TEXT"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'KRCParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  KRCParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  KrcFileContext krcFile() {
    dynamic _localctx = KrcFileContext(context, state);
    enterRule(_localctx, 0, RULE_krcFile);
    try {
      enterOuterAlt(_localctx, 1);
      state = 48;
      lines();
      state = 49;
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

  TimedLineContext timedLine() {
    dynamic _localctx = TimedLineContext(context, state);
    enterRule(_localctx, 2, RULE_timedLine);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 51;
      timeTag();
      state = 53;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        state = 52;
        untimedText();
        break;
      }
      state = 58;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 28) != 0)) {
        state = 55;
        word();
        state = 60;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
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

  WordContext word() {
    dynamic _localctx = WordContext(context, state);
    enterRule(_localctx, 4, RULE_word);
    try {
      enterOuterAlt(_localctx, 1);
      state = 61;
      wordTime();
      state = 63;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 2, context)) {
      case 1:
        state = 62;
        wordText();
        break;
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

  UntimedTextContext untimedText() {
    dynamic _localctx = UntimedTextContext(context, state);
    enterRule(_localctx, 6, RULE_untimedText);
    try {
      enterOuterAlt(_localctx, 1);
      state = 65;
      wordText();
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  WordTextContext wordText() {
    dynamic _localctx = WordTextContext(context, state);
    enterRule(_localctx, 8, RULE_wordText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 68;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 67;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 348) != 0))) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 70;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 3, context);
      } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  TimeTagContext timeTag() {
    dynamic _localctx = TimeTagContext(context, state);
    enterRule(_localctx, 10, RULE_timeTag);
    try {
      enterOuterAlt(_localctx, 1);
      state = 72;
      match(TOKEN_TAG_OPEN);
      state = 73;
      clockFields();
      state = 74;
      match(TOKEN_TAG_CLOSE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  ClockFieldsContext clockFields() {
    dynamic _localctx = ClockFieldsContext(context, state);
    enterRule(_localctx, 12, RULE_clockFields);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 76;
      _localctx.startMs = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.startMs = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 77;
      match(TOKEN_COMMA);
      state = 78;
      _localctx.durationMs = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.durationMs = errorHandler.recoverInline(this);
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

  WordTimeContext wordTime() {
    dynamic _localctx = WordTimeContext(context, state);
    enterRule(_localctx, 14, RULE_wordTime);
    try {
      state = 83;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_WORD_TIME:
        enterOuterAlt(_localctx, 1);
        state = 80;
        match(TOKEN_WORD_TIME);
        break;
      case TOKEN_UNCLOSED_WORD:
        enterOuterAlt(_localctx, 2);
        state = 81;
        missingWordClose();
        break;
      case TOKEN_PARTIAL_WORD:
        enterOuterAlt(_localctx, 3);
        state = 82;
        incompleteWordTag();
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

  MissingWordCloseContext missingWordClose() {
    dynamic _localctx = MissingWordCloseContext(context, state);
    enterRule(_localctx, 16, RULE_missingWordClose);
    try {
      enterOuterAlt(_localctx, 1);
      state = 85;
      match(TOKEN_UNCLOSED_WORD);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  IncompleteWordTagContext incompleteWordTag() {
    dynamic _localctx = IncompleteWordTagContext(context, state);
    enterRule(_localctx, 18, RULE_incompleteWordTag);
    try {
      enterOuterAlt(_localctx, 1);
      state = 87;
      match(TOKEN_PARTIAL_WORD);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  LinesContext lines() {
    dynamic _localctx = LinesContext(context, state);
    enterRule(_localctx, 20, RULE_lines);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 95;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 90;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65470) != 0)) {
            state = 89;
            line();
          }

          state = 92;
          match(TOKEN_NEWLINE);
        }
        state = 97;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      }
      state = 99;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65470) != 0)) {
        state = 98;
        line();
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

  LineContext line() {
    dynamic _localctx = LineContext(context, state);
    enterRule(_localctx, 22, RULE_line);
    int _la;
    try {
      int _alt;
      state = 121;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 13, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 101;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 103;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 8, context)) {
        case 1:
          state = 102;
          match(TOKEN_SPACE);
          break;
        }
        state = 105;
        entry();
        state = 115;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 107;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 106;
              match(TOKEN_SPACE);
            }

            state = 111;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
            case 1:
              state = 109;
              mergedLine();
              break;
            case 2:
              state = 110;
              brokenTag();
              break;
            }
          }
          state = 117;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        }
        state = 119;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 118;
          match(TOKEN_SPACE);
        }

        break;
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

  EntryContext entry() {
    dynamic _localctx = EntryContext(context, state);
    enterRule(_localctx, 24, RULE_entry);
    try {
      state = 127;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 14, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 123;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 124;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 125;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 126;
        unexpectedText();
        break;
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

  IdLineContext idLine() {
    dynamic _localctx = IdLineContext(context, state);
    enterRule(_localctx, 26, RULE_idLine);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 129;
      match(TOKEN_TAG_OPEN);
      state = 130;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 131;
      match(TOKEN_COLON);
      state = 132;
      idValue();
      state = 133;
      match(TOKEN_TAG_CLOSE);
      state = 135;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_TAG_CLOSE) {
        state = 134;
        extraClosingBracket();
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

  IdValueContext idValue() {
    dynamic _localctx = IdValueContext(context, state);
    enterRule(_localctx, 28, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 142;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 17, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 140;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 16, context)) {
          case 1:
            state = 137;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 832) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 138;
            annotation();
            break;
          case 3:
            state = 139;
            numericAnnotation();
            break;
          }
        }
        state = 144;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 17, context);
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

  NumericAnnotationContext numericAnnotation() {
    dynamic _localctx = NumericAnnotationContext(context, state);
    enterRule(_localctx, 30, RULE_numericAnnotation);
    try {
      enterOuterAlt(_localctx, 1);
      state = 145;
      match(TOKEN_TAG_OPEN);
      state = 146;
      number();
      state = 147;
      match(TOKEN_TAG_CLOSE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  NumberContext number() {
    dynamic _localctx = NumberContext(context, state);
    enterRule(_localctx, 32, RULE_number);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 149;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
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

  AnnotationContext annotation() {
    dynamic _localctx = AnnotationContext(context, state);
    enterRule(_localctx, 34, RULE_annotation);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 151;
      match(TOKEN_TAG_OPEN);
      state = 152;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 156;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 63678) != 0)) {
        state = 153;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 1856) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 158;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 159;
      match(TOKEN_TAG_CLOSE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  MergedLineContext mergedLine() {
    dynamic _localctx = MergedLineContext(context, state);
    enterRule(_localctx, 36, RULE_mergedLine);
    try {
      state = 163;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 19, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 161;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 162;
        timedLine();
        break;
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

  ExtraClosingBracketContext extraClosingBracket() {
    dynamic _localctx = ExtraClosingBracketContext(context, state);
    enterRule(_localctx, 38, RULE_extraClosingBracket);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 166;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      do {
        state = 165;
        match(TOKEN_TAG_CLOSE);
        state = 168;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      } while (_la == TOKEN_TAG_CLOSE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  BrokenTagContext brokenTag() {
    dynamic _localctx = BrokenTagContext(context, state);
    enterRule(_localctx, 40, RULE_brokenTag);
    try {
      state = 172;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 21, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 170;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 171;
        incompleteTag();
        break;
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

  MissingClosingBracketContext missingClosingBracket() {
    dynamic _localctx = MissingClosingBracketContext(context, state);
    enterRule(_localctx, 42, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 174;
      match(TOKEN_TAG_OPEN);
      state = 178;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 175;
        match(TOKEN_ID_KEY);
        state = 176;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 177;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 180;
      idValue();
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  IncompleteTagContext incompleteTag() {
    dynamic _localctx = IncompleteTagContext(context, state);
    enterRule(_localctx, 44, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 182;
      match(TOKEN_TAG_OPEN);
      state = 186;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 23, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 183;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 188;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 23, context);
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

  UnexpectedTextContext unexpectedText() {
    dynamic _localctx = UnexpectedTextContext(context, state);
    enterRule(_localctx, 46, RULE_unexpectedText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 190;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 189;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 192;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 24, context);
      } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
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
      4,1,15,195,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,1,0,1,0,1,0,1,1,1,1,3,1,54,8,1,1,1,5,
      1,57,8,1,10,1,12,1,60,9,1,1,2,1,2,3,2,64,8,2,1,3,1,3,1,4,4,4,69,8,
      4,11,4,12,4,70,1,5,1,5,1,5,1,5,1,6,1,6,1,6,1,6,1,7,1,7,1,7,3,7,84,
      8,7,1,8,1,8,1,9,1,9,1,10,3,10,91,8,10,1,10,5,10,94,8,10,10,10,12,10,
      97,9,10,1,10,3,10,100,8,10,1,11,1,11,3,11,104,8,11,1,11,1,11,3,11,
      108,8,11,1,11,1,11,3,11,112,8,11,5,11,114,8,11,10,11,12,11,117,9,11,
      1,11,3,11,120,8,11,3,11,122,8,11,1,12,1,12,1,12,1,12,3,12,128,8,12,
      1,13,1,13,1,13,1,13,1,13,1,13,3,13,136,8,13,1,14,1,14,1,14,5,14,141,
      8,14,10,14,12,14,144,9,14,1,15,1,15,1,15,1,15,1,16,1,16,1,17,1,17,
      1,17,5,17,155,8,17,10,17,12,17,158,9,17,1,17,1,17,1,18,1,18,3,18,164,
      8,18,1,19,4,19,167,8,19,11,19,12,19,168,1,20,1,20,3,20,173,8,20,1,
      21,1,21,1,21,1,21,3,21,179,8,21,1,21,1,21,1,22,1,22,5,22,185,8,22,
      10,22,12,22,188,9,22,1,23,4,23,191,8,23,11,23,12,23,192,1,23,0,0,24,
      0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44,46,
      0,6,3,0,2,4,6,6,8,8,1,0,12,13,2,0,6,6,8,9,1,0,14,15,2,0,6,6,8,10,2,
      0,6,6,8,8,199,0,48,1,0,0,0,2,51,1,0,0,0,4,61,1,0,0,0,6,65,1,0,0,0,
      8,68,1,0,0,0,10,72,1,0,0,0,12,76,1,0,0,0,14,83,1,0,0,0,16,85,1,0,0,
      0,18,87,1,0,0,0,20,95,1,0,0,0,22,121,1,0,0,0,24,127,1,0,0,0,26,129,
      1,0,0,0,28,142,1,0,0,0,30,145,1,0,0,0,32,149,1,0,0,0,34,151,1,0,0,
      0,36,163,1,0,0,0,38,166,1,0,0,0,40,172,1,0,0,0,42,174,1,0,0,0,44,182,
      1,0,0,0,46,190,1,0,0,0,48,49,3,20,10,0,49,50,5,0,0,1,50,1,1,0,0,0,
      51,53,3,10,5,0,52,54,3,6,3,0,53,52,1,0,0,0,53,54,1,0,0,0,54,58,1,0,
      0,0,55,57,3,4,2,0,56,55,1,0,0,0,57,60,1,0,0,0,58,56,1,0,0,0,58,59,
      1,0,0,0,59,3,1,0,0,0,60,58,1,0,0,0,61,63,3,14,7,0,62,64,3,8,4,0,63,
      62,1,0,0,0,63,64,1,0,0,0,64,5,1,0,0,0,65,66,3,8,4,0,66,7,1,0,0,0,67,
      69,8,0,0,0,68,67,1,0,0,0,69,70,1,0,0,0,70,68,1,0,0,0,70,71,1,0,0,0,
      71,9,1,0,0,0,72,73,5,8,0,0,73,74,3,12,6,0,74,75,5,9,0,0,75,11,1,0,
      0,0,76,77,7,1,0,0,77,78,5,1,0,0,78,79,7,1,0,0,79,13,1,0,0,0,80,84,
      5,2,0,0,81,84,3,16,8,0,82,84,3,18,9,0,83,80,1,0,0,0,83,81,1,0,0,0,
      83,82,1,0,0,0,84,15,1,0,0,0,85,86,5,3,0,0,86,17,1,0,0,0,87,88,5,4,
      0,0,88,19,1,0,0,0,89,91,3,22,11,0,90,89,1,0,0,0,90,91,1,0,0,0,91,92,
      1,0,0,0,92,94,5,6,0,0,93,90,1,0,0,0,94,97,1,0,0,0,95,93,1,0,0,0,95,
      96,1,0,0,0,96,99,1,0,0,0,97,95,1,0,0,0,98,100,3,22,11,0,99,98,1,0,
      0,0,99,100,1,0,0,0,100,21,1,0,0,0,101,122,5,7,0,0,102,104,5,7,0,0,
      103,102,1,0,0,0,103,104,1,0,0,0,104,105,1,0,0,0,105,115,3,24,12,0,
      106,108,5,7,0,0,107,106,1,0,0,0,107,108,1,0,0,0,108,111,1,0,0,0,109,
      112,3,36,18,0,110,112,3,40,20,0,111,109,1,0,0,0,111,110,1,0,0,0,112,
      114,1,0,0,0,113,107,1,0,0,0,114,117,1,0,0,0,115,113,1,0,0,0,115,116,
      1,0,0,0,116,119,1,0,0,0,117,115,1,0,0,0,118,120,5,7,0,0,119,118,1,
      0,0,0,119,120,1,0,0,0,120,122,1,0,0,0,121,101,1,0,0,0,121,103,1,0,
      0,0,122,23,1,0,0,0,123,128,3,26,13,0,124,128,3,2,1,0,125,128,3,40,
      20,0,126,128,3,46,23,0,127,123,1,0,0,0,127,124,1,0,0,0,127,125,1,0,
      0,0,127,126,1,0,0,0,128,25,1,0,0,0,129,130,5,8,0,0,130,131,5,14,0,
      0,131,132,5,10,0,0,132,133,3,28,14,0,133,135,5,9,0,0,134,136,3,38,
      19,0,135,134,1,0,0,0,135,136,1,0,0,0,136,27,1,0,0,0,137,141,8,2,0,
      0,138,141,3,34,17,0,139,141,3,30,15,0,140,137,1,0,0,0,140,138,1,0,
      0,0,140,139,1,0,0,0,141,144,1,0,0,0,142,140,1,0,0,0,142,143,1,0,0,
      0,143,29,1,0,0,0,144,142,1,0,0,0,145,146,5,8,0,0,146,147,3,32,16,0,
      147,148,5,9,0,0,148,31,1,0,0,0,149,150,7,1,0,0,150,33,1,0,0,0,151,
      152,5,8,0,0,152,156,7,3,0,0,153,155,8,4,0,0,154,153,1,0,0,0,155,158,
      1,0,0,0,156,154,1,0,0,0,156,157,1,0,0,0,157,159,1,0,0,0,158,156,1,
      0,0,0,159,160,5,9,0,0,160,35,1,0,0,0,161,164,3,26,13,0,162,164,3,2,
      1,0,163,161,1,0,0,0,163,162,1,0,0,0,164,37,1,0,0,0,165,167,5,9,0,0,
      166,165,1,0,0,0,167,168,1,0,0,0,168,166,1,0,0,0,168,169,1,0,0,0,169,
      39,1,0,0,0,170,173,3,42,21,0,171,173,3,44,22,0,172,170,1,0,0,0,172,
      171,1,0,0,0,173,41,1,0,0,0,174,178,5,8,0,0,175,176,5,14,0,0,176,179,
      5,10,0,0,177,179,3,12,6,0,178,175,1,0,0,0,178,177,1,0,0,0,179,180,
      1,0,0,0,180,181,3,28,14,0,181,43,1,0,0,0,182,186,5,8,0,0,183,185,8,
      5,0,0,184,183,1,0,0,0,185,188,1,0,0,0,186,184,1,0,0,0,186,187,1,0,
      0,0,187,45,1,0,0,0,188,186,1,0,0,0,189,191,8,5,0,0,190,189,1,0,0,0,
      191,192,1,0,0,0,192,190,1,0,0,0,192,193,1,0,0,0,193,47,1,0,0,0,25,
      53,58,63,70,83,90,95,99,103,107,111,115,119,121,127,135,140,142,156,
      163,168,172,178,186,192
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class KrcFileContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(KRCParser.TOKEN_EOF, 0);
  KrcFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_krcFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitKrcFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimedLineContext extends ParserRuleContext {
  TimeTagContext? timeTag() => getRuleContext<TimeTagContext>(0);
  UntimedTextContext? untimedText() => getRuleContext<UntimedTextContext>(0);
  List<WordContext> words() => getRuleContexts<WordContext>();
  WordContext? word(int i) => getRuleContext<WordContext>(i);
  TimedLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timedLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitTimedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class WordContext extends ParserRuleContext {
  WordTimeContext? wordTime() => getRuleContext<WordTimeContext>(0);
  WordTextContext? wordText() => getRuleContext<WordTextContext>(0);
  WordContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_word;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitWord(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class UntimedTextContext extends ParserRuleContext {
  WordTextContext? wordText() => getRuleContext<WordTextContext>(0);
  UntimedTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_untimedText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitUntimedText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class WordTextContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  List<TerminalNode> WORD_TIMEs() => getTokens(KRCParser.TOKEN_WORD_TIME);
  TerminalNode? WORD_TIME(int i) => getToken(KRCParser.TOKEN_WORD_TIME, i);
  List<TerminalNode> UNCLOSED_WORDs() => getTokens(KRCParser.TOKEN_UNCLOSED_WORD);
  TerminalNode? UNCLOSED_WORD(int i) => getToken(KRCParser.TOKEN_UNCLOSED_WORD, i);
  List<TerminalNode> PARTIAL_WORDs() => getTokens(KRCParser.TOKEN_PARTIAL_WORD);
  TerminalNode? PARTIAL_WORD(int i) => getToken(KRCParser.TOKEN_PARTIAL_WORD, i);
  WordTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_wordText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitWordText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimeTagContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(KRCParser.TOKEN_TAG_OPEN, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(KRCParser.TOKEN_TAG_CLOSE, 0);
  TimeTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timeTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitTimeTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ClockFieldsContext extends ParserRuleContext {
  Token? startMs;
  Token? durationMs;
  TerminalNode? COMMA() => getToken(KRCParser.TOKEN_COMMA, 0);
  List<TerminalNode> DIGITs() => getTokens(KRCParser.TOKEN_DIGIT);
  TerminalNode? DIGIT(int i) => getToken(KRCParser.TOKEN_DIGIT, i);
  List<TerminalNode> TIME_NUMs() => getTokens(KRCParser.TOKEN_TIME_NUM);
  TerminalNode? TIME_NUM(int i) => getToken(KRCParser.TOKEN_TIME_NUM, i);
  ClockFieldsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_clockFields;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitClockFields(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class WordTimeContext extends ParserRuleContext {
  TerminalNode? WORD_TIME() => getToken(KRCParser.TOKEN_WORD_TIME, 0);
  MissingWordCloseContext? missingWordClose() => getRuleContext<MissingWordCloseContext>(0);
  IncompleteWordTagContext? incompleteWordTag() => getRuleContext<IncompleteWordTagContext>(0);
  WordTimeContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_wordTime;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitWordTime(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingWordCloseContext extends ParserRuleContext {
  TerminalNode? UNCLOSED_WORD() => getToken(KRCParser.TOKEN_UNCLOSED_WORD, 0);
  MissingWordCloseContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingWordClose;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitMissingWordClose(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteWordTagContext extends ParserRuleContext {
  TerminalNode? PARTIAL_WORD() => getToken(KRCParser.TOKEN_PARTIAL_WORD, 0);
  IncompleteWordTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteWordTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitIncompleteWordTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LinesContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  List<LineContext> lines() => getRuleContexts<LineContext>();
  LineContext? line(int i) => getRuleContext<LineContext>(i);
  LinesContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lines;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitLines(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineContext extends ParserRuleContext {
  List<TerminalNode> SPACEs() => getTokens(KRCParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(KRCParser.TOKEN_SPACE, i);
  EntryContext? entry() => getRuleContext<EntryContext>(0);
  List<MergedLineContext> mergedLines() => getRuleContexts<MergedLineContext>();
  MergedLineContext? mergedLine(int i) => getRuleContext<MergedLineContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  LineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_line;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class EntryContext extends ParserRuleContext {
  IdLineContext? idLine() => getRuleContext<IdLineContext>(0);
  TimedLineContext? timedLine() => getRuleContext<TimedLineContext>(0);
  BrokenTagContext? brokenTag() => getRuleContext<BrokenTagContext>(0);
  UnexpectedTextContext? unexpectedText() => getRuleContext<UnexpectedTextContext>(0);
  EntryContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_entry;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitEntry(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdLineContext extends ParserRuleContext {
  Token? key;
  TerminalNode? TAG_OPEN() => getToken(KRCParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(KRCParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(KRCParser.TOKEN_TAG_CLOSE, 0);
  TerminalNode? ID_KEY() => getToken(KRCParser.TOKEN_ID_KEY, 0);
  ExtraClosingBracketContext? extraClosingBracket() => getRuleContext<ExtraClosingBracketContext>(0);
  IdLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitIdLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdValueContext extends ParserRuleContext {
  List<AnnotationContext> annotations() => getRuleContexts<AnnotationContext>();
  AnnotationContext? annotation(int i) => getRuleContext<AnnotationContext>(i);
  List<NumericAnnotationContext> numericAnnotations() => getRuleContexts<NumericAnnotationContext>();
  NumericAnnotationContext? numericAnnotation(int i) => getRuleContext<NumericAnnotationContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(KRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(KRCParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  IdValueContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idValue;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitIdValue(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumericAnnotationContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(KRCParser.TOKEN_TAG_OPEN, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(KRCParser.TOKEN_TAG_CLOSE, 0);
  NumericAnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_numericAnnotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitNumericAnnotation(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumberContext extends ParserRuleContext {
  TerminalNode? DIGIT() => getToken(KRCParser.TOKEN_DIGIT, 0);
  TerminalNode? TIME_NUM() => getToken(KRCParser.TOKEN_TIME_NUM, 0);
  NumberContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_number;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitNumber(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class AnnotationContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(KRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(KRCParser.TOKEN_TAG_CLOSE, i);
  TerminalNode? ID_KEY() => getToken(KRCParser.TOKEN_ID_KEY, 0);
  TerminalNode? LYRICS_TEXT() => getToken(KRCParser.TOKEN_LYRICS_TEXT, 0);
  List<TerminalNode> COLONs() => getTokens(KRCParser.TOKEN_COLON);
  TerminalNode? COLON(int i) => getToken(KRCParser.TOKEN_COLON, i);
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  AnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_annotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitAnnotation(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MergedLineContext extends ParserRuleContext {
  IdLineContext? idLine() => getRuleContext<IdLineContext>(0);
  TimedLineContext? timedLine() => getRuleContext<TimedLineContext>(0);
  MergedLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_mergedLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitMergedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ExtraClosingBracketContext extends ParserRuleContext {
  List<TerminalNode> TAG_CLOSEs() => getTokens(KRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(KRCParser.TOKEN_TAG_CLOSE, i);
  ExtraClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_extraClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitExtraClosingBracket(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class BrokenTagContext extends ParserRuleContext {
  MissingClosingBracketContext? missingClosingBracket() => getRuleContext<MissingClosingBracketContext>(0);
  IncompleteTagContext? incompleteTag() => getRuleContext<IncompleteTagContext>(0);
  BrokenTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_brokenTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitBrokenTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingClosingBracketContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(KRCParser.TOKEN_TAG_OPEN, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? ID_KEY() => getToken(KRCParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(KRCParser.TOKEN_COLON, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  MissingClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitMissingClosingBracket(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteTagContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  IncompleteTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitIncompleteTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class UnexpectedTextContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  UnexpectedTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_unexpectedText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitUnexpectedText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
