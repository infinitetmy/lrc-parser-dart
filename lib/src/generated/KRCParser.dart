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
          RULE_missingClosingBracket = 21, RULE_incompleteTag = 22, RULE_unexpectedText = 23,
          RULE_document = 24, RULE_metadataDocument = 25, RULE_lyricsDocument = 26,
          RULE_skippedClock = 27, RULE_skippedId = 28;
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
    'missingClosingBracket', 'incompleteTag', 'unexpectedText', 'document',
    'metadataDocument', 'lyricsDocument', 'skippedClock', 'skippedId'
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
      state = 58;
      lines();
      state = 59;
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
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 61;
      timeTag();
      state = 63;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        state = 62;
        untimedText();
        break;
      }
      state = 68;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 65;
          word();
        }
        state = 70;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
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
      state = 71;
      wordTime();
      state = 73;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 2, context)) {
      case 1:
        state = 72;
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
      state = 75;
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
      state = 78;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 77;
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
        state = 80;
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
      state = 82;
      match(TOKEN_TAG_OPEN);
      state = 83;
      clockFields();
      state = 84;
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
      state = 86;
      _localctx.startMs = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.startMs = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 87;
      match(TOKEN_COMMA);
      state = 88;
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
      state = 93;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_WORD_TIME:
        enterOuterAlt(_localctx, 1);
        state = 90;
        match(TOKEN_WORD_TIME);
        break;
      case TOKEN_UNCLOSED_WORD:
        enterOuterAlt(_localctx, 2);
        state = 91;
        missingWordClose();
        break;
      case TOKEN_PARTIAL_WORD:
        enterOuterAlt(_localctx, 3);
        state = 92;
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
      state = 95;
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
      state = 97;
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
      state = 105;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 100;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65470) != 0)) {
            state = 99;
            line();
          }

          state = 102;
          match(TOKEN_NEWLINE);
        }
        state = 107;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      }
      state = 109;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65470) != 0)) {
        state = 108;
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
      state = 131;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 13, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 111;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 113;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 8, context)) {
        case 1:
          state = 112;
          match(TOKEN_SPACE);
          break;
        }
        state = 115;
        entry();
        state = 125;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 117;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 116;
              match(TOKEN_SPACE);
            }

            state = 121;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
            case 1:
              state = 119;
              mergedLine();
              break;
            case 2:
              state = 120;
              brokenTag();
              break;
            }
          }
          state = 127;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        }
        state = 129;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 128;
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
      state = 137;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 14, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 133;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 134;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 135;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 136;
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
    try {
      enterOuterAlt(_localctx, 1);
      state = 139;
      match(TOKEN_TAG_OPEN);
      state = 140;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 141;
      match(TOKEN_COLON);
      state = 142;
      idValue();
      state = 143;
      match(TOKEN_TAG_CLOSE);
      state = 145;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 15, context)) {
      case 1:
        state = 144;
        extraClosingBracket();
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

  IdValueContext idValue() {
    dynamic _localctx = IdValueContext(context, state);
    enterRule(_localctx, 28, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 152;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 17, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 150;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 16, context)) {
          case 1:
            state = 147;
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
            state = 148;
            annotation();
            break;
          case 3:
            state = 149;
            numericAnnotation();
            break;
          }
        }
        state = 154;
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
      state = 155;
      match(TOKEN_TAG_OPEN);
      state = 156;
      number();
      state = 157;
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
      state = 159;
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
      state = 161;
      match(TOKEN_TAG_OPEN);
      state = 162;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 166;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 63678) != 0)) {
        state = 163;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 1856) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 168;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 169;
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
      state = 173;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 19, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 171;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 172;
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
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 176;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 175;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 178;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 20, context);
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

  BrokenTagContext brokenTag() {
    dynamic _localctx = BrokenTagContext(context, state);
    enterRule(_localctx, 40, RULE_brokenTag);
    try {
      state = 182;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 21, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 180;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 181;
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
      state = 184;
      match(TOKEN_TAG_OPEN);
      state = 188;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 185;
        match(TOKEN_ID_KEY);
        state = 186;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 187;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 190;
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
      state = 192;
      match(TOKEN_TAG_OPEN);
      state = 196;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 23, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 193;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 198;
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
      state = 200;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 199;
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
        state = 202;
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

  DocumentContext document() {
    dynamic _localctx = DocumentContext(context, state);
    enterRule(_localctx, 48, RULE_document);
    try {
      enterOuterAlt(_localctx, 1);
      state = 204;
      lines();
      state = 205;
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

  MetadataDocumentContext metadataDocument() {
    dynamic _localctx = MetadataDocumentContext(context, state);
    enterRule(_localctx, 50, RULE_metadataDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 213;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65534) != 0)) {
        state = 211;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 25, context)) {
        case 1:
          state = 207;
          idLine();
          break;
        case 2:
          state = 208;
          skippedClock();
          break;
        case 3:
          state = 209;
          brokenTag();
          break;
        case 4:
          state = 210;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
          break;
        }
        state = 215;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 216;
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

  LyricsDocumentContext lyricsDocument() {
    dynamic _localctx = LyricsDocumentContext(context, state);
    enterRule(_localctx, 52, RULE_lyricsDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 224;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65534) != 0)) {
        state = 222;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
        case 1:
          state = 218;
          timedLine();
          break;
        case 2:
          state = 219;
          skippedId();
          break;
        case 3:
          state = 220;
          brokenTag();
          break;
        case 4:
          state = 221;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
          break;
        }
        state = 226;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 227;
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

  SkippedClockContext skippedClock() {
    dynamic _localctx = SkippedClockContext(context, state);
    enterRule(_localctx, 54, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 229;
      match(TOKEN_TAG_OPEN);
      state = 230;
      number();
      state = 234;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 231;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 236;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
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

  SkippedIdContext skippedId() {
    dynamic _localctx = SkippedIdContext(context, state);
    enterRule(_localctx, 56, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 237;
      match(TOKEN_TAG_OPEN);
      state = 238;
      match(TOKEN_ID_KEY);
      state = 239;
      match(TOKEN_COLON);
      state = 245;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 31, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 243;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 30, context)) {
          case 1:
            state = 240;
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
            state = 241;
            annotation();
            break;
          case 3:
            state = 242;
            numericAnnotation();
            break;
          }
        }
        state = 247;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 31, context);
      }
      state = 251;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 32, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 248;
          match(TOKEN_TAG_CLOSE);
        }
        state = 253;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 32, context);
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
      4,1,15,255,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,1,0,1,0,1,0,1,1,1,1,3,1,64,8,1,1,1,5,1,67,8,1,10,1,12,
      1,70,9,1,1,2,1,2,3,2,74,8,2,1,3,1,3,1,4,4,4,79,8,4,11,4,12,4,80,1,
      5,1,5,1,5,1,5,1,6,1,6,1,6,1,6,1,7,1,7,1,7,3,7,94,8,7,1,8,1,8,1,9,1,
      9,1,10,3,10,101,8,10,1,10,5,10,104,8,10,10,10,12,10,107,9,10,1,10,
      3,10,110,8,10,1,11,1,11,3,11,114,8,11,1,11,1,11,3,11,118,8,11,1,11,
      1,11,3,11,122,8,11,5,11,124,8,11,10,11,12,11,127,9,11,1,11,3,11,130,
      8,11,3,11,132,8,11,1,12,1,12,1,12,1,12,3,12,138,8,12,1,13,1,13,1,13,
      1,13,1,13,1,13,3,13,146,8,13,1,14,1,14,1,14,5,14,151,8,14,10,14,12,
      14,154,9,14,1,15,1,15,1,15,1,15,1,16,1,16,1,17,1,17,1,17,5,17,165,
      8,17,10,17,12,17,168,9,17,1,17,1,17,1,18,1,18,3,18,174,8,18,1,19,4,
      19,177,8,19,11,19,12,19,178,1,20,1,20,3,20,183,8,20,1,21,1,21,1,21,
      1,21,3,21,189,8,21,1,21,1,21,1,22,1,22,5,22,195,8,22,10,22,12,22,198,
      9,22,1,23,4,23,201,8,23,11,23,12,23,202,1,24,1,24,1,24,1,25,1,25,1,
      25,1,25,5,25,212,8,25,10,25,12,25,215,9,25,1,25,1,25,1,26,1,26,1,26,
      1,26,5,26,223,8,26,10,26,12,26,226,9,26,1,26,1,26,1,27,1,27,1,27,5,
      27,233,8,27,10,27,12,27,236,9,27,1,28,1,28,1,28,1,28,1,28,1,28,5,28,
      244,8,28,10,28,12,28,247,9,28,1,28,5,28,250,8,28,10,28,12,28,253,9,
      28,1,28,0,0,29,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,
      38,40,42,44,46,48,50,52,54,56,0,7,3,0,2,4,6,6,8,8,1,0,12,13,2,0,6,
      6,8,9,1,0,14,15,2,0,6,6,8,10,2,0,6,6,8,8,1,0,8,8,267,0,58,1,0,0,0,
      2,61,1,0,0,0,4,71,1,0,0,0,6,75,1,0,0,0,8,78,1,0,0,0,10,82,1,0,0,0,
      12,86,1,0,0,0,14,93,1,0,0,0,16,95,1,0,0,0,18,97,1,0,0,0,20,105,1,0,
      0,0,22,131,1,0,0,0,24,137,1,0,0,0,26,139,1,0,0,0,28,152,1,0,0,0,30,
      155,1,0,0,0,32,159,1,0,0,0,34,161,1,0,0,0,36,173,1,0,0,0,38,176,1,
      0,0,0,40,182,1,0,0,0,42,184,1,0,0,0,44,192,1,0,0,0,46,200,1,0,0,0,
      48,204,1,0,0,0,50,213,1,0,0,0,52,224,1,0,0,0,54,229,1,0,0,0,56,237,
      1,0,0,0,58,59,3,20,10,0,59,60,5,0,0,1,60,1,1,0,0,0,61,63,3,10,5,0,
      62,64,3,6,3,0,63,62,1,0,0,0,63,64,1,0,0,0,64,68,1,0,0,0,65,67,3,4,
      2,0,66,65,1,0,0,0,67,70,1,0,0,0,68,66,1,0,0,0,68,69,1,0,0,0,69,3,1,
      0,0,0,70,68,1,0,0,0,71,73,3,14,7,0,72,74,3,8,4,0,73,72,1,0,0,0,73,
      74,1,0,0,0,74,5,1,0,0,0,75,76,3,8,4,0,76,7,1,0,0,0,77,79,8,0,0,0,78,
      77,1,0,0,0,79,80,1,0,0,0,80,78,1,0,0,0,80,81,1,0,0,0,81,9,1,0,0,0,
      82,83,5,8,0,0,83,84,3,12,6,0,84,85,5,9,0,0,85,11,1,0,0,0,86,87,7,1,
      0,0,87,88,5,1,0,0,88,89,7,1,0,0,89,13,1,0,0,0,90,94,5,2,0,0,91,94,
      3,16,8,0,92,94,3,18,9,0,93,90,1,0,0,0,93,91,1,0,0,0,93,92,1,0,0,0,
      94,15,1,0,0,0,95,96,5,3,0,0,96,17,1,0,0,0,97,98,5,4,0,0,98,19,1,0,
      0,0,99,101,3,22,11,0,100,99,1,0,0,0,100,101,1,0,0,0,101,102,1,0,0,
      0,102,104,5,6,0,0,103,100,1,0,0,0,104,107,1,0,0,0,105,103,1,0,0,0,
      105,106,1,0,0,0,106,109,1,0,0,0,107,105,1,0,0,0,108,110,3,22,11,0,
      109,108,1,0,0,0,109,110,1,0,0,0,110,21,1,0,0,0,111,132,5,7,0,0,112,
      114,5,7,0,0,113,112,1,0,0,0,113,114,1,0,0,0,114,115,1,0,0,0,115,125,
      3,24,12,0,116,118,5,7,0,0,117,116,1,0,0,0,117,118,1,0,0,0,118,121,
      1,0,0,0,119,122,3,36,18,0,120,122,3,40,20,0,121,119,1,0,0,0,121,120,
      1,0,0,0,122,124,1,0,0,0,123,117,1,0,0,0,124,127,1,0,0,0,125,123,1,
      0,0,0,125,126,1,0,0,0,126,129,1,0,0,0,127,125,1,0,0,0,128,130,5,7,
      0,0,129,128,1,0,0,0,129,130,1,0,0,0,130,132,1,0,0,0,131,111,1,0,0,
      0,131,113,1,0,0,0,132,23,1,0,0,0,133,138,3,26,13,0,134,138,3,2,1,0,
      135,138,3,40,20,0,136,138,3,46,23,0,137,133,1,0,0,0,137,134,1,0,0,
      0,137,135,1,0,0,0,137,136,1,0,0,0,138,25,1,0,0,0,139,140,5,8,0,0,140,
      141,5,14,0,0,141,142,5,10,0,0,142,143,3,28,14,0,143,145,5,9,0,0,144,
      146,3,38,19,0,145,144,1,0,0,0,145,146,1,0,0,0,146,27,1,0,0,0,147,151,
      8,2,0,0,148,151,3,34,17,0,149,151,3,30,15,0,150,147,1,0,0,0,150,148,
      1,0,0,0,150,149,1,0,0,0,151,154,1,0,0,0,152,150,1,0,0,0,152,153,1,
      0,0,0,153,29,1,0,0,0,154,152,1,0,0,0,155,156,5,8,0,0,156,157,3,32,
      16,0,157,158,5,9,0,0,158,31,1,0,0,0,159,160,7,1,0,0,160,33,1,0,0,0,
      161,162,5,8,0,0,162,166,7,3,0,0,163,165,8,4,0,0,164,163,1,0,0,0,165,
      168,1,0,0,0,166,164,1,0,0,0,166,167,1,0,0,0,167,169,1,0,0,0,168,166,
      1,0,0,0,169,170,5,9,0,0,170,35,1,0,0,0,171,174,3,26,13,0,172,174,3,
      2,1,0,173,171,1,0,0,0,173,172,1,0,0,0,174,37,1,0,0,0,175,177,5,9,0,
      0,176,175,1,0,0,0,177,178,1,0,0,0,178,176,1,0,0,0,178,179,1,0,0,0,
      179,39,1,0,0,0,180,183,3,42,21,0,181,183,3,44,22,0,182,180,1,0,0,0,
      182,181,1,0,0,0,183,41,1,0,0,0,184,188,5,8,0,0,185,186,5,14,0,0,186,
      189,5,10,0,0,187,189,3,12,6,0,188,185,1,0,0,0,188,187,1,0,0,0,189,
      190,1,0,0,0,190,191,3,28,14,0,191,43,1,0,0,0,192,196,5,8,0,0,193,195,
      8,5,0,0,194,193,1,0,0,0,195,198,1,0,0,0,196,194,1,0,0,0,196,197,1,
      0,0,0,197,45,1,0,0,0,198,196,1,0,0,0,199,201,8,5,0,0,200,199,1,0,0,
      0,201,202,1,0,0,0,202,200,1,0,0,0,202,203,1,0,0,0,203,47,1,0,0,0,204,
      205,3,20,10,0,205,206,5,0,0,1,206,49,1,0,0,0,207,212,3,26,13,0,208,
      212,3,54,27,0,209,212,3,40,20,0,210,212,8,6,0,0,211,207,1,0,0,0,211,
      208,1,0,0,0,211,209,1,0,0,0,211,210,1,0,0,0,212,215,1,0,0,0,213,211,
      1,0,0,0,213,214,1,0,0,0,214,216,1,0,0,0,215,213,1,0,0,0,216,217,5,
      0,0,1,217,51,1,0,0,0,218,223,3,2,1,0,219,223,3,56,28,0,220,223,3,40,
      20,0,221,223,8,6,0,0,222,218,1,0,0,0,222,219,1,0,0,0,222,220,1,0,0,
      0,222,221,1,0,0,0,223,226,1,0,0,0,224,222,1,0,0,0,224,225,1,0,0,0,
      225,227,1,0,0,0,226,224,1,0,0,0,227,228,5,0,0,1,228,53,1,0,0,0,229,
      230,5,8,0,0,230,234,3,32,16,0,231,233,8,5,0,0,232,231,1,0,0,0,233,
      236,1,0,0,0,234,232,1,0,0,0,234,235,1,0,0,0,235,55,1,0,0,0,236,234,
      1,0,0,0,237,238,5,8,0,0,238,239,5,14,0,0,239,245,5,10,0,0,240,244,
      8,2,0,0,241,244,3,34,17,0,242,244,3,30,15,0,243,240,1,0,0,0,243,241,
      1,0,0,0,243,242,1,0,0,0,244,247,1,0,0,0,245,243,1,0,0,0,245,246,1,
      0,0,0,246,251,1,0,0,0,247,245,1,0,0,0,248,250,5,9,0,0,249,248,1,0,
      0,0,250,253,1,0,0,0,251,249,1,0,0,0,251,252,1,0,0,0,252,57,1,0,0,0,
      253,251,1,0,0,0,33,63,68,73,80,93,100,105,109,113,117,121,125,129,
      131,137,145,150,152,166,173,178,182,188,196,202,211,213,222,224,234,
      243,245,251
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

class DocumentContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(KRCParser.TOKEN_EOF, 0);
  DocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_document;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MetadataDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(KRCParser.TOKEN_EOF, 0);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<SkippedClockContext> skippedClocks() => getRuleContexts<SkippedClockContext>();
  SkippedClockContext? skippedClock(int i) => getRuleContext<SkippedClockContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  MetadataDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitMetadataDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(KRCParser.TOKEN_EOF, 0);
  List<TimedLineContext> timedLines() => getRuleContexts<TimedLineContext>();
  TimedLineContext? timedLine(int i) => getRuleContext<TimedLineContext>(i);
  List<SkippedIdContext> skippedIds() => getRuleContexts<SkippedIdContext>();
  SkippedIdContext? skippedId(int i) => getRuleContext<SkippedIdContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  LyricsDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyricsDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitLyricsDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedClockContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  SkippedClockContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedClock;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitSkippedClock(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedIdContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(KRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(KRCParser.TOKEN_TAG_OPEN, i);
  TerminalNode? ID_KEY() => getToken(KRCParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(KRCParser.TOKEN_COLON, 0);
  List<AnnotationContext> annotations() => getRuleContexts<AnnotationContext>();
  AnnotationContext? annotation(int i) => getRuleContext<AnnotationContext>(i);
  List<NumericAnnotationContext> numericAnnotations() => getRuleContexts<NumericAnnotationContext>();
  NumericAnnotationContext? numericAnnotation(int i) => getRuleContext<NumericAnnotationContext>(i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(KRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(KRCParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(KRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(KRCParser.TOKEN_NEWLINE, i);
  SkippedIdContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedId;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitSkippedId(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
