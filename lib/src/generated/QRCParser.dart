// Generated from grammars/qrc/QRCParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'QRCParserVisitor.dart';
import 'QRCParserBaseVisitor.dart';
const int RULE_qrcFile = 0, RULE_timedLine = 1, RULE_word = 2, RULE_untimedText = 3,
          RULE_wordText = 4, RULE_timeTag = 5, RULE_clockFields = 6, RULE_wordTime = 7,
          RULE_missingWordClose = 8, RULE_incompleteWordTag = 9, RULE_lines = 10,
          RULE_line = 11, RULE_entry = 12, RULE_idLine = 13, RULE_idValue = 14,
          RULE_numericAnnotation = 15, RULE_number = 16, RULE_annotation = 17,
          RULE_mergedLine = 18, RULE_extraClosingBracket = 19, RULE_brokenTag = 20,
          RULE_missingClosingBracket = 21, RULE_incompleteTag = 22, RULE_unexpectedText = 23,
          RULE_document = 24, RULE_metadataDocument = 25, RULE_lyricsDocument = 26,
          RULE_skippedClock = 27, RULE_skippedId = 28;
class QRCParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_XML_START = 1, TOKEN_XML_END = 2, TOKEN_COMMA = 3,
                   TOKEN_WORD_TIME = 4, TOKEN_UNCLOSED_WORD = 5, TOKEN_PARTIAL_WORD = 6,
                   TOKEN_BOM = 7, TOKEN_NEWLINE = 8, TOKEN_SPACE = 9, TOKEN_TAG_OPEN = 10,
                   TOKEN_TAG_CLOSE = 11, TOKEN_COLON = 12, TOKEN_DOT = 13,
                   TOKEN_DIGIT = 14, TOKEN_TIME_NUM = 15, TOKEN_ID_KEY = 16,
                   TOKEN_LYRICS_TEXT = 17;

  @override
  final List<String> ruleNames = [
    'qrcFile', 'timedLine', 'word', 'untimedText', 'wordText', 'timeTag',
    'clockFields', 'wordTime', 'missingWordClose', 'incompleteWordTag',
    'lines', 'line', 'entry', 'idLine', 'idValue', 'numericAnnotation',
    'number', 'annotation', 'mergedLine', 'extraClosingBracket', 'brokenTag',
    'missingClosingBracket', 'incompleteTag', 'unexpectedText', 'document',
    'metadataDocument', 'lyricsDocument', 'skippedClock', 'skippedId'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, null, null, "','", null, null, null, "'\\uFEFF'", null, null,
      "'['", "']'", "':'", "'.'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "XML_START", "XML_END", "COMMA", "WORD_TIME", "UNCLOSED_WORD",
      "PARTIAL_WORD", "BOM", "NEWLINE", "SPACE", "TAG_OPEN", "TAG_CLOSE",
      "COLON", "DOT", "DIGIT", "TIME_NUM", "ID_KEY", "LYRICS_TEXT"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'QRCParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  QRCParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  QrcFileContext qrcFile() {
    dynamic _localctx = QrcFileContext(context, state);
    enterRule(_localctx, 0, RULE_qrcFile);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 63;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        state = 58;
        match(TOKEN_XML_START);
        state = 59;
        lines();
        state = 60;
        match(TOKEN_XML_END);
        break;
      case 2:
        state = 62;
        lines();
        break;
      }
      state = 68;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE || _la == TOKEN_SPACE) {
        state = 65;
        _la = tokenStream.LA(1)!;
        if (!(_la == TOKEN_NEWLINE || _la == TOKEN_SPACE)) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 70;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 71;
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
      state = 73;
      timeTag();
      state = 77;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 74;
          word();
        }
        state = 79;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      }
      state = 81;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 3, context)) {
      case 1:
        state = 80;
        untimedText();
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

  WordContext word() {
    dynamic _localctx = WordContext(context, state);
    enterRule(_localctx, 4, RULE_word);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 84;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 260746) != 0)) {
        state = 83;
        wordText();
      }

      state = 86;
      wordTime();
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
      state = 88;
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
      state = 91;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 90;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 1396) != 0))) {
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
        state = 93;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 5, context);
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
      state = 95;
      match(TOKEN_TAG_OPEN);
      state = 96;
      clockFields();
      state = 97;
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
      state = 99;
      _localctx.startMs = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.startMs = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 100;
      match(TOKEN_COMMA);
      state = 101;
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
      state = 106;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_WORD_TIME:
        enterOuterAlt(_localctx, 1);
        state = 103;
        match(TOKEN_WORD_TIME);
        break;
      case TOKEN_UNCLOSED_WORD:
        enterOuterAlt(_localctx, 2);
        state = 104;
        missingWordClose();
        break;
      case TOKEN_PARTIAL_WORD:
        enterOuterAlt(_localctx, 3);
        state = 105;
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
      state = 108;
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
      state = 110;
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
      state = 118;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 8, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 113;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 261886) != 0)) {
            state = 112;
            line();
          }

          state = 115;
          match(TOKEN_NEWLINE);
        }
        state = 120;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 8, context);
      }
      state = 122;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 9, context)) {
      case 1:
        state = 121;
        line();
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

  LineContext line() {
    dynamic _localctx = LineContext(context, state);
    enterRule(_localctx, 22, RULE_line);
    int _la;
    try {
      int _alt;
      state = 144;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 15, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 124;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 126;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
        case 1:
          state = 125;
          match(TOKEN_SPACE);
          break;
        }
        state = 128;
        entry();
        state = 138;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 13, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 130;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 129;
              match(TOKEN_SPACE);
            }

            state = 134;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 12, context)) {
            case 1:
              state = 132;
              mergedLine();
              break;
            case 2:
              state = 133;
              brokenTag();
              break;
            }
          }
          state = 140;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 13, context);
        }
        state = 142;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 14, context)) {
        case 1:
          state = 141;
          match(TOKEN_SPACE);
          break;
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
      state = 150;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 16, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 146;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 147;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 148;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 149;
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
      state = 152;
      match(TOKEN_TAG_OPEN);
      state = 153;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 154;
      match(TOKEN_COLON);
      state = 155;
      idValue();
      state = 156;
      match(TOKEN_TAG_CLOSE);
      state = 158;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 17, context)) {
      case 1:
        state = 157;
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
      state = 165;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 19, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 163;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 18, context)) {
          case 1:
            state = 160;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 3328) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 161;
            annotation();
            break;
          case 3:
            state = 162;
            numericAnnotation();
            break;
          }
        }
        state = 167;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 19, context);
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
      state = 168;
      match(TOKEN_TAG_OPEN);
      state = 169;
      number();
      state = 170;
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
      state = 172;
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
      state = 174;
      match(TOKEN_TAG_OPEN);
      state = 175;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 179;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 254718) != 0)) {
        state = 176;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 7424) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 181;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 182;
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
      state = 186;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 21, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 184;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 185;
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
      state = 189;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 188;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 191;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 22, context);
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
      state = 195;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 23, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 193;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 194;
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
      state = 197;
      match(TOKEN_TAG_OPEN);
      state = 201;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 198;
        match(TOKEN_ID_KEY);
        state = 199;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 200;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 203;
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
      state = 205;
      match(TOKEN_TAG_OPEN);
      state = 209;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 206;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 211;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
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
      state = 213;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 212;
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
        state = 215;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 26, context);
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
      state = 217;
      lines();
      state = 218;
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
      state = 226;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 262142) != 0)) {
        state = 224;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
        case 1:
          state = 220;
          idLine();
          break;
        case 2:
          state = 221;
          skippedClock();
          break;
        case 3:
          state = 222;
          brokenTag();
          break;
        case 4:
          state = 223;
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
        state = 228;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 229;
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
      state = 237;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 262142) != 0)) {
        state = 235;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 29, context)) {
        case 1:
          state = 231;
          timedLine();
          break;
        case 2:
          state = 232;
          skippedId();
          break;
        case 3:
          state = 233;
          brokenTag();
          break;
        case 4:
          state = 234;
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
        state = 239;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 240;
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
      state = 242;
      match(TOKEN_TAG_OPEN);
      state = 243;
      number();
      state = 247;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 31, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 244;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 249;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 31, context);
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
      state = 250;
      match(TOKEN_TAG_OPEN);
      state = 251;
      match(TOKEN_ID_KEY);
      state = 252;
      match(TOKEN_COLON);
      state = 258;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 33, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 256;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 32, context)) {
          case 1:
            state = 253;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 3328) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 254;
            annotation();
            break;
          case 3:
            state = 255;
            numericAnnotation();
            break;
          }
        }
        state = 260;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 33, context);
      }
      state = 264;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 261;
          match(TOKEN_TAG_CLOSE);
        }
        state = 266;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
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
      4,1,17,268,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,1,0,1,0,1,0,1,0,1,0,3,0,64,8,0,1,0,5,0,67,8,0,10,0,12,
      0,70,9,0,1,0,1,0,1,1,1,1,5,1,76,8,1,10,1,12,1,79,9,1,1,1,3,1,82,8,
      1,1,2,3,2,85,8,2,1,2,1,2,1,3,1,3,1,4,4,4,92,8,4,11,4,12,4,93,1,5,1,
      5,1,5,1,5,1,6,1,6,1,6,1,6,1,7,1,7,1,7,3,7,107,8,7,1,8,1,8,1,9,1,9,
      1,10,3,10,114,8,10,1,10,5,10,117,8,10,10,10,12,10,120,9,10,1,10,3,
      10,123,8,10,1,11,1,11,3,11,127,8,11,1,11,1,11,3,11,131,8,11,1,11,1,
      11,3,11,135,8,11,5,11,137,8,11,10,11,12,11,140,9,11,1,11,3,11,143,
      8,11,3,11,145,8,11,1,12,1,12,1,12,1,12,3,12,151,8,12,1,13,1,13,1,13,
      1,13,1,13,1,13,3,13,159,8,13,1,14,1,14,1,14,5,14,164,8,14,10,14,12,
      14,167,9,14,1,15,1,15,1,15,1,15,1,16,1,16,1,17,1,17,1,17,5,17,178,
      8,17,10,17,12,17,181,9,17,1,17,1,17,1,18,1,18,3,18,187,8,18,1,19,4,
      19,190,8,19,11,19,12,19,191,1,20,1,20,3,20,196,8,20,1,21,1,21,1,21,
      1,21,3,21,202,8,21,1,21,1,21,1,22,1,22,5,22,208,8,22,10,22,12,22,211,
      9,22,1,23,4,23,214,8,23,11,23,12,23,215,1,24,1,24,1,24,1,25,1,25,1,
      25,1,25,5,25,225,8,25,10,25,12,25,228,9,25,1,25,1,25,1,26,1,26,1,26,
      1,26,5,26,236,8,26,10,26,12,26,239,9,26,1,26,1,26,1,27,1,27,1,27,5,
      27,246,8,27,10,27,12,27,249,9,27,1,28,1,28,1,28,1,28,1,28,1,28,5,28,
      257,8,28,10,28,12,28,260,9,28,1,28,5,28,263,8,28,10,28,12,28,266,9,
      28,1,28,0,0,29,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,
      38,40,42,44,46,48,50,52,54,56,0,8,1,0,8,9,4,0,2,2,4,6,8,8,10,10,1,
      0,14,15,2,0,8,8,10,11,1,0,16,17,2,0,8,8,10,12,2,0,8,8,10,10,1,0,10,
      10,282,0,63,1,0,0,0,2,73,1,0,0,0,4,84,1,0,0,0,6,88,1,0,0,0,8,91,1,
      0,0,0,10,95,1,0,0,0,12,99,1,0,0,0,14,106,1,0,0,0,16,108,1,0,0,0,18,
      110,1,0,0,0,20,118,1,0,0,0,22,144,1,0,0,0,24,150,1,0,0,0,26,152,1,
      0,0,0,28,165,1,0,0,0,30,168,1,0,0,0,32,172,1,0,0,0,34,174,1,0,0,0,
      36,186,1,0,0,0,38,189,1,0,0,0,40,195,1,0,0,0,42,197,1,0,0,0,44,205,
      1,0,0,0,46,213,1,0,0,0,48,217,1,0,0,0,50,226,1,0,0,0,52,237,1,0,0,
      0,54,242,1,0,0,0,56,250,1,0,0,0,58,59,5,1,0,0,59,60,3,20,10,0,60,61,
      5,2,0,0,61,64,1,0,0,0,62,64,3,20,10,0,63,58,1,0,0,0,63,62,1,0,0,0,
      64,68,1,0,0,0,65,67,7,0,0,0,66,65,1,0,0,0,67,70,1,0,0,0,68,66,1,0,
      0,0,68,69,1,0,0,0,69,71,1,0,0,0,70,68,1,0,0,0,71,72,5,0,0,1,72,1,1,
      0,0,0,73,77,3,10,5,0,74,76,3,4,2,0,75,74,1,0,0,0,76,79,1,0,0,0,77,
      75,1,0,0,0,77,78,1,0,0,0,78,81,1,0,0,0,79,77,1,0,0,0,80,82,3,6,3,0,
      81,80,1,0,0,0,81,82,1,0,0,0,82,3,1,0,0,0,83,85,3,8,4,0,84,83,1,0,0,
      0,84,85,1,0,0,0,85,86,1,0,0,0,86,87,3,14,7,0,87,5,1,0,0,0,88,89,3,
      8,4,0,89,7,1,0,0,0,90,92,8,1,0,0,91,90,1,0,0,0,92,93,1,0,0,0,93,91,
      1,0,0,0,93,94,1,0,0,0,94,9,1,0,0,0,95,96,5,10,0,0,96,97,3,12,6,0,97,
      98,5,11,0,0,98,11,1,0,0,0,99,100,7,2,0,0,100,101,5,3,0,0,101,102,7,
      2,0,0,102,13,1,0,0,0,103,107,5,4,0,0,104,107,3,16,8,0,105,107,3,18,
      9,0,106,103,1,0,0,0,106,104,1,0,0,0,106,105,1,0,0,0,107,15,1,0,0,0,
      108,109,5,5,0,0,109,17,1,0,0,0,110,111,5,6,0,0,111,19,1,0,0,0,112,
      114,3,22,11,0,113,112,1,0,0,0,113,114,1,0,0,0,114,115,1,0,0,0,115,
      117,5,8,0,0,116,113,1,0,0,0,117,120,1,0,0,0,118,116,1,0,0,0,118,119,
      1,0,0,0,119,122,1,0,0,0,120,118,1,0,0,0,121,123,3,22,11,0,122,121,
      1,0,0,0,122,123,1,0,0,0,123,21,1,0,0,0,124,145,5,9,0,0,125,127,5,9,
      0,0,126,125,1,0,0,0,126,127,1,0,0,0,127,128,1,0,0,0,128,138,3,24,12,
      0,129,131,5,9,0,0,130,129,1,0,0,0,130,131,1,0,0,0,131,134,1,0,0,0,
      132,135,3,36,18,0,133,135,3,40,20,0,134,132,1,0,0,0,134,133,1,0,0,
      0,135,137,1,0,0,0,136,130,1,0,0,0,137,140,1,0,0,0,138,136,1,0,0,0,
      138,139,1,0,0,0,139,142,1,0,0,0,140,138,1,0,0,0,141,143,5,9,0,0,142,
      141,1,0,0,0,142,143,1,0,0,0,143,145,1,0,0,0,144,124,1,0,0,0,144,126,
      1,0,0,0,145,23,1,0,0,0,146,151,3,26,13,0,147,151,3,2,1,0,148,151,3,
      40,20,0,149,151,3,46,23,0,150,146,1,0,0,0,150,147,1,0,0,0,150,148,
      1,0,0,0,150,149,1,0,0,0,151,25,1,0,0,0,152,153,5,10,0,0,153,154,5,
      16,0,0,154,155,5,12,0,0,155,156,3,28,14,0,156,158,5,11,0,0,157,159,
      3,38,19,0,158,157,1,0,0,0,158,159,1,0,0,0,159,27,1,0,0,0,160,164,8,
      3,0,0,161,164,3,34,17,0,162,164,3,30,15,0,163,160,1,0,0,0,163,161,
      1,0,0,0,163,162,1,0,0,0,164,167,1,0,0,0,165,163,1,0,0,0,165,166,1,
      0,0,0,166,29,1,0,0,0,167,165,1,0,0,0,168,169,5,10,0,0,169,170,3,32,
      16,0,170,171,5,11,0,0,171,31,1,0,0,0,172,173,7,2,0,0,173,33,1,0,0,
      0,174,175,5,10,0,0,175,179,7,4,0,0,176,178,8,5,0,0,177,176,1,0,0,0,
      178,181,1,0,0,0,179,177,1,0,0,0,179,180,1,0,0,0,180,182,1,0,0,0,181,
      179,1,0,0,0,182,183,5,11,0,0,183,35,1,0,0,0,184,187,3,26,13,0,185,
      187,3,2,1,0,186,184,1,0,0,0,186,185,1,0,0,0,187,37,1,0,0,0,188,190,
      5,11,0,0,189,188,1,0,0,0,190,191,1,0,0,0,191,189,1,0,0,0,191,192,1,
      0,0,0,192,39,1,0,0,0,193,196,3,42,21,0,194,196,3,44,22,0,195,193,1,
      0,0,0,195,194,1,0,0,0,196,41,1,0,0,0,197,201,5,10,0,0,198,199,5,16,
      0,0,199,202,5,12,0,0,200,202,3,12,6,0,201,198,1,0,0,0,201,200,1,0,
      0,0,202,203,1,0,0,0,203,204,3,28,14,0,204,43,1,0,0,0,205,209,5,10,
      0,0,206,208,8,6,0,0,207,206,1,0,0,0,208,211,1,0,0,0,209,207,1,0,0,
      0,209,210,1,0,0,0,210,45,1,0,0,0,211,209,1,0,0,0,212,214,8,6,0,0,213,
      212,1,0,0,0,214,215,1,0,0,0,215,213,1,0,0,0,215,216,1,0,0,0,216,47,
      1,0,0,0,217,218,3,20,10,0,218,219,5,0,0,1,219,49,1,0,0,0,220,225,3,
      26,13,0,221,225,3,54,27,0,222,225,3,40,20,0,223,225,8,7,0,0,224,220,
      1,0,0,0,224,221,1,0,0,0,224,222,1,0,0,0,224,223,1,0,0,0,225,228,1,
      0,0,0,226,224,1,0,0,0,226,227,1,0,0,0,227,229,1,0,0,0,228,226,1,0,
      0,0,229,230,5,0,0,1,230,51,1,0,0,0,231,236,3,2,1,0,232,236,3,56,28,
      0,233,236,3,40,20,0,234,236,8,7,0,0,235,231,1,0,0,0,235,232,1,0,0,
      0,235,233,1,0,0,0,235,234,1,0,0,0,236,239,1,0,0,0,237,235,1,0,0,0,
      237,238,1,0,0,0,238,240,1,0,0,0,239,237,1,0,0,0,240,241,5,0,0,1,241,
      53,1,0,0,0,242,243,5,10,0,0,243,247,3,32,16,0,244,246,8,6,0,0,245,
      244,1,0,0,0,246,249,1,0,0,0,247,245,1,0,0,0,247,248,1,0,0,0,248,55,
      1,0,0,0,249,247,1,0,0,0,250,251,5,10,0,0,251,252,5,16,0,0,252,258,
      5,12,0,0,253,257,8,3,0,0,254,257,3,34,17,0,255,257,3,30,15,0,256,253,
      1,0,0,0,256,254,1,0,0,0,256,255,1,0,0,0,257,260,1,0,0,0,258,256,1,
      0,0,0,258,259,1,0,0,0,259,264,1,0,0,0,260,258,1,0,0,0,261,263,5,11,
      0,0,262,261,1,0,0,0,263,266,1,0,0,0,264,262,1,0,0,0,264,265,1,0,0,
      0,265,57,1,0,0,0,266,264,1,0,0,0,35,63,68,77,81,84,93,106,113,118,
      122,126,130,134,138,142,144,150,158,163,165,179,186,191,195,201,209,
      215,224,226,235,237,247,256,258,264
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class QrcFileContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(QRCParser.TOKEN_EOF, 0);
  TerminalNode? XML_START() => getToken(QRCParser.TOKEN_XML_START, 0);
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? XML_END() => getToken(QRCParser.TOKEN_XML_END, 0);
  List<TerminalNode> SPACEs() => getTokens(QRCParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(QRCParser.TOKEN_SPACE, i);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  QrcFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_qrcFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitQrcFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimedLineContext extends ParserRuleContext {
  TimeTagContext? timeTag() => getRuleContext<TimeTagContext>(0);
  List<WordContext> words() => getRuleContexts<WordContext>();
  WordContext? word(int i) => getRuleContext<WordContext>(i);
  UntimedTextContext? untimedText() => getRuleContext<UntimedTextContext>(0);
  TimedLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timedLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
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
    if (visitor is QRCParserVisitor<T>) {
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
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitUntimedText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class WordTextContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  List<TerminalNode> WORD_TIMEs() => getTokens(QRCParser.TOKEN_WORD_TIME);
  TerminalNode? WORD_TIME(int i) => getToken(QRCParser.TOKEN_WORD_TIME, i);
  List<TerminalNode> UNCLOSED_WORDs() => getTokens(QRCParser.TOKEN_UNCLOSED_WORD);
  TerminalNode? UNCLOSED_WORD(int i) => getToken(QRCParser.TOKEN_UNCLOSED_WORD, i);
  List<TerminalNode> PARTIAL_WORDs() => getTokens(QRCParser.TOKEN_PARTIAL_WORD);
  TerminalNode? PARTIAL_WORD(int i) => getToken(QRCParser.TOKEN_PARTIAL_WORD, i);
  List<TerminalNode> XML_ENDs() => getTokens(QRCParser.TOKEN_XML_END);
  TerminalNode? XML_END(int i) => getToken(QRCParser.TOKEN_XML_END, i);
  WordTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_wordText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitWordText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimeTagContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(QRCParser.TOKEN_TAG_OPEN, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(QRCParser.TOKEN_TAG_CLOSE, 0);
  TimeTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timeTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitTimeTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ClockFieldsContext extends ParserRuleContext {
  Token? startMs;
  Token? durationMs;
  TerminalNode? COMMA() => getToken(QRCParser.TOKEN_COMMA, 0);
  List<TerminalNode> DIGITs() => getTokens(QRCParser.TOKEN_DIGIT);
  TerminalNode? DIGIT(int i) => getToken(QRCParser.TOKEN_DIGIT, i);
  List<TerminalNode> TIME_NUMs() => getTokens(QRCParser.TOKEN_TIME_NUM);
  TerminalNode? TIME_NUM(int i) => getToken(QRCParser.TOKEN_TIME_NUM, i);
  ClockFieldsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_clockFields;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitClockFields(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class WordTimeContext extends ParserRuleContext {
  TerminalNode? WORD_TIME() => getToken(QRCParser.TOKEN_WORD_TIME, 0);
  MissingWordCloseContext? missingWordClose() => getRuleContext<MissingWordCloseContext>(0);
  IncompleteWordTagContext? incompleteWordTag() => getRuleContext<IncompleteWordTagContext>(0);
  WordTimeContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_wordTime;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitWordTime(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingWordCloseContext extends ParserRuleContext {
  TerminalNode? UNCLOSED_WORD() => getToken(QRCParser.TOKEN_UNCLOSED_WORD, 0);
  MissingWordCloseContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingWordClose;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitMissingWordClose(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteWordTagContext extends ParserRuleContext {
  TerminalNode? PARTIAL_WORD() => getToken(QRCParser.TOKEN_PARTIAL_WORD, 0);
  IncompleteWordTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteWordTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitIncompleteWordTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LinesContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  List<LineContext> lines() => getRuleContexts<LineContext>();
  LineContext? line(int i) => getRuleContext<LineContext>(i);
  LinesContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lines;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitLines(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineContext extends ParserRuleContext {
  List<TerminalNode> SPACEs() => getTokens(QRCParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(QRCParser.TOKEN_SPACE, i);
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
    if (visitor is QRCParserVisitor<T>) {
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
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitEntry(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdLineContext extends ParserRuleContext {
  Token? key;
  TerminalNode? TAG_OPEN() => getToken(QRCParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(QRCParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(QRCParser.TOKEN_TAG_CLOSE, 0);
  TerminalNode? ID_KEY() => getToken(QRCParser.TOKEN_ID_KEY, 0);
  ExtraClosingBracketContext? extraClosingBracket() => getRuleContext<ExtraClosingBracketContext>(0);
  IdLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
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
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(QRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(QRCParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  IdValueContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idValue;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitIdValue(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumericAnnotationContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(QRCParser.TOKEN_TAG_OPEN, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(QRCParser.TOKEN_TAG_CLOSE, 0);
  NumericAnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_numericAnnotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitNumericAnnotation(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumberContext extends ParserRuleContext {
  TerminalNode? DIGIT() => getToken(QRCParser.TOKEN_DIGIT, 0);
  TerminalNode? TIME_NUM() => getToken(QRCParser.TOKEN_TIME_NUM, 0);
  NumberContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_number;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitNumber(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class AnnotationContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(QRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(QRCParser.TOKEN_TAG_CLOSE, i);
  TerminalNode? ID_KEY() => getToken(QRCParser.TOKEN_ID_KEY, 0);
  TerminalNode? LYRICS_TEXT() => getToken(QRCParser.TOKEN_LYRICS_TEXT, 0);
  List<TerminalNode> COLONs() => getTokens(QRCParser.TOKEN_COLON);
  TerminalNode? COLON(int i) => getToken(QRCParser.TOKEN_COLON, i);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  AnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_annotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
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
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitMergedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ExtraClosingBracketContext extends ParserRuleContext {
  List<TerminalNode> TAG_CLOSEs() => getTokens(QRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(QRCParser.TOKEN_TAG_CLOSE, i);
  ExtraClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_extraClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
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
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitBrokenTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingClosingBracketContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(QRCParser.TOKEN_TAG_OPEN, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? ID_KEY() => getToken(QRCParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(QRCParser.TOKEN_COLON, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  MissingClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitMissingClosingBracket(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteTagContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  IncompleteTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitIncompleteTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class UnexpectedTextContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  UnexpectedTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_unexpectedText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitUnexpectedText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class DocumentContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(QRCParser.TOKEN_EOF, 0);
  DocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_document;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MetadataDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(QRCParser.TOKEN_EOF, 0);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<SkippedClockContext> skippedClocks() => getRuleContexts<SkippedClockContext>();
  SkippedClockContext? skippedClock(int i) => getRuleContext<SkippedClockContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  MetadataDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitMetadataDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(QRCParser.TOKEN_EOF, 0);
  List<TimedLineContext> timedLines() => getRuleContexts<TimedLineContext>();
  TimedLineContext? timedLine(int i) => getRuleContext<TimedLineContext>(i);
  List<SkippedIdContext> skippedIds() => getRuleContexts<SkippedIdContext>();
  SkippedIdContext? skippedId(int i) => getRuleContext<SkippedIdContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  LyricsDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyricsDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitLyricsDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedClockContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  SkippedClockContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedClock;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitSkippedClock(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedIdContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(QRCParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(QRCParser.TOKEN_TAG_OPEN, i);
  TerminalNode? ID_KEY() => getToken(QRCParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(QRCParser.TOKEN_COLON, 0);
  List<AnnotationContext> annotations() => getRuleContexts<AnnotationContext>();
  AnnotationContext? annotation(int i) => getRuleContext<AnnotationContext>(i);
  List<NumericAnnotationContext> numericAnnotations() => getRuleContexts<NumericAnnotationContext>();
  NumericAnnotationContext? numericAnnotation(int i) => getRuleContext<NumericAnnotationContext>(i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(QRCParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(QRCParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(QRCParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(QRCParser.TOKEN_NEWLINE, i);
  SkippedIdContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedId;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitSkippedId(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
