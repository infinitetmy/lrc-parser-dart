// Generated from grammars/qrc/QRCParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'QRCParserVisitor.dart';
import 'QRCParserBaseVisitor.dart';
const int RULE_qrcFile = 0, RULE_timedLine = 1, RULE_word = 2, RULE_untimedText = 3,
          RULE_wordText = 4, RULE_timeTag = 5, RULE_clockFields = 6, RULE_wordTime = 7,
          RULE_missingWordClose = 8, RULE_incompleteWordTag = 9, RULE_lines = 10,
          RULE_line = 11, RULE_entry = 12, RULE_idLine = 13, RULE_idValue = 14,
          RULE_numericAnnotation = 15, RULE_number = 16, RULE_metadataKey = 17,
          RULE_annotation = 18, RULE_mergedLine = 19, RULE_extraClosingBracket = 20,
          RULE_brokenTag = 21, RULE_missingClosingBracket = 22, RULE_incompleteTag = 23,
          RULE_unexpectedText = 24, RULE_document = 25, RULE_metadataDocument = 26,
          RULE_lyricsDocument = 27, RULE_skippedClock = 28, RULE_skippedId = 29;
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
    'number', 'metadataKey', 'annotation', 'mergedLine', 'extraClosingBracket',
    'brokenTag', 'missingClosingBracket', 'incompleteTag', 'unexpectedText',
    'document', 'metadataDocument', 'lyricsDocument', 'skippedClock', 'skippedId'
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
      state = 65;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        state = 60;
        match(TOKEN_XML_START);
        state = 61;
        lines();
        state = 62;
        match(TOKEN_XML_END);
        break;
      case 2:
        state = 64;
        lines();
        break;
      }
      state = 70;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE || _la == TOKEN_SPACE) {
        state = 67;
        _la = tokenStream.LA(1)!;
        if (!(_la == TOKEN_NEWLINE || _la == TOKEN_SPACE)) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 72;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 73;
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
      state = 75;
      timeTag();
      state = 79;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 76;
          word();
        }
        state = 81;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      }
      state = 83;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 3, context)) {
      case 1:
        state = 82;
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
      state = 86;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 260746) != 0)) {
        state = 85;
        wordText();
      }

      state = 88;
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
      state = 90;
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
      state = 93;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 92;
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
        state = 95;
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
      state = 97;
      match(TOKEN_TAG_OPEN);
      state = 98;
      clockFields();
      state = 99;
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
      state = 101;
      _localctx.startMs = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.startMs = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 102;
      match(TOKEN_COMMA);
      state = 103;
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
      state = 108;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_WORD_TIME:
        enterOuterAlt(_localctx, 1);
        state = 105;
        match(TOKEN_WORD_TIME);
        break;
      case TOKEN_UNCLOSED_WORD:
        enterOuterAlt(_localctx, 2);
        state = 106;
        missingWordClose();
        break;
      case TOKEN_PARTIAL_WORD:
        enterOuterAlt(_localctx, 3);
        state = 107;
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
      state = 110;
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
      state = 112;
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
      state = 120;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 8, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 115;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 261886) != 0)) {
            state = 114;
            line();
          }

          state = 117;
          match(TOKEN_NEWLINE);
        }
        state = 122;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 8, context);
      }
      state = 124;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 9, context)) {
      case 1:
        state = 123;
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
      state = 146;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 15, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 126;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 128;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
        case 1:
          state = 127;
          match(TOKEN_SPACE);
          break;
        }
        state = 130;
        entry();
        state = 140;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 13, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 132;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 131;
              match(TOKEN_SPACE);
            }

            state = 136;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 12, context)) {
            case 1:
              state = 134;
              mergedLine();
              break;
            case 2:
              state = 135;
              brokenTag();
              break;
            }
          }
          state = 142;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 13, context);
        }
        state = 144;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 14, context)) {
        case 1:
          state = 143;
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
      state = 152;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 16, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 148;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 149;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 150;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 151;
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
      state = 154;
      match(TOKEN_TAG_OPEN);
      state = 155;
      _localctx.key = metadataKey();
      state = 156;
      match(TOKEN_COLON);
      state = 157;
      idValue();
      state = 158;
      match(TOKEN_TAG_CLOSE);
      state = 160;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 17, context)) {
      case 1:
        state = 159;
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
      state = 167;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 19, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 165;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 18, context)) {
          case 1:
            state = 162;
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
            state = 163;
            annotation();
            break;
          case 3:
            state = 164;
            numericAnnotation();
            break;
          }
        }
        state = 169;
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
      state = 170;
      match(TOKEN_TAG_OPEN);
      state = 171;
      number();
      state = 172;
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
      state = 174;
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

  MetadataKeyContext metadataKey() {
    dynamic _localctx = MetadataKeyContext(context, state);
    enterRule(_localctx, 34, RULE_metadataKey);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 177;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
        state = 176;
        number();
      }

      state = 179;
      match(TOKEN_ID_KEY);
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
    enterRule(_localctx, 36, RULE_annotation);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 181;
      match(TOKEN_TAG_OPEN);
      state = 182;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 186;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 254718) != 0)) {
        state = 183;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 7424) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 188;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 189;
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
    enterRule(_localctx, 38, RULE_mergedLine);
    try {
      state = 193;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 22, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 191;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 192;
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
    enterRule(_localctx, 40, RULE_extraClosingBracket);
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 196;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 195;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 198;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 23, context);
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
    enterRule(_localctx, 42, RULE_brokenTag);
    try {
      state = 202;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 24, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 200;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 201;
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
    enterRule(_localctx, 44, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 204;
      match(TOKEN_TAG_OPEN);
      state = 209;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 25, context)) {
      case 1:
        state = 205;
        metadataKey();
        state = 206;
        match(TOKEN_COLON);
        break;
      case 2:
        state = 208;
        clockFields();
        break;
      }
      state = 211;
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
    enterRule(_localctx, 46, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 213;
      match(TOKEN_TAG_OPEN);
      state = 217;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 26, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 214;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 219;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 26, context);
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
    enterRule(_localctx, 48, RULE_unexpectedText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 221;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 220;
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
        state = 223;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 27, context);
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
    enterRule(_localctx, 50, RULE_document);
    try {
      enterOuterAlt(_localctx, 1);
      state = 225;
      lines();
      state = 226;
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
    enterRule(_localctx, 52, RULE_metadataDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 234;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 262142) != 0)) {
        state = 232;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 28, context)) {
        case 1:
          state = 228;
          idLine();
          break;
        case 2:
          state = 229;
          skippedClock();
          break;
        case 3:
          state = 230;
          brokenTag();
          break;
        case 4:
          state = 231;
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
        state = 236;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 237;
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
    enterRule(_localctx, 54, RULE_lyricsDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 245;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 262142) != 0)) {
        state = 243;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 30, context)) {
        case 1:
          state = 239;
          timedLine();
          break;
        case 2:
          state = 240;
          skippedId();
          break;
        case 3:
          state = 241;
          brokenTag();
          break;
        case 4:
          state = 242;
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
        state = 247;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 248;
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
    enterRule(_localctx, 56, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 250;
      match(TOKEN_TAG_OPEN);
      state = 251;
      number();
      state = 255;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 32, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 252;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 257;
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

  SkippedIdContext skippedId() {
    dynamic _localctx = SkippedIdContext(context, state);
    enterRule(_localctx, 58, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 258;
      match(TOKEN_TAG_OPEN);
      state = 259;
      metadataKey();
      state = 260;
      match(TOKEN_COLON);
      state = 266;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 264;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 33, context)) {
          case 1:
            state = 261;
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
            state = 262;
            annotation();
            break;
          case 3:
            state = 263;
            numericAnnotation();
            break;
          }
        }
        state = 268;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
      }
      state = 272;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 35, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 269;
          match(TOKEN_TAG_CLOSE);
        }
        state = 274;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 35, context);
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
      4,1,17,276,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,1,0,1,0,1,0,1,0,1,0,3,0,66,8,0,1,0,5,0,69,8,
      0,10,0,12,0,72,9,0,1,0,1,0,1,1,1,1,5,1,78,8,1,10,1,12,1,81,9,1,1,1,
      3,1,84,8,1,1,2,3,2,87,8,2,1,2,1,2,1,3,1,3,1,4,4,4,94,8,4,11,4,12,4,
      95,1,5,1,5,1,5,1,5,1,6,1,6,1,6,1,6,1,7,1,7,1,7,3,7,109,8,7,1,8,1,8,
      1,9,1,9,1,10,3,10,116,8,10,1,10,5,10,119,8,10,10,10,12,10,122,9,10,
      1,10,3,10,125,8,10,1,11,1,11,3,11,129,8,11,1,11,1,11,3,11,133,8,11,
      1,11,1,11,3,11,137,8,11,5,11,139,8,11,10,11,12,11,142,9,11,1,11,3,
      11,145,8,11,3,11,147,8,11,1,12,1,12,1,12,1,12,3,12,153,8,12,1,13,1,
      13,1,13,1,13,1,13,1,13,3,13,161,8,13,1,14,1,14,1,14,5,14,166,8,14,
      10,14,12,14,169,9,14,1,15,1,15,1,15,1,15,1,16,1,16,1,17,3,17,178,8,
      17,1,17,1,17,1,18,1,18,1,18,5,18,185,8,18,10,18,12,18,188,9,18,1,18,
      1,18,1,19,1,19,3,19,194,8,19,1,20,4,20,197,8,20,11,20,12,20,198,1,
      21,1,21,3,21,203,8,21,1,22,1,22,1,22,1,22,1,22,3,22,210,8,22,1,22,
      1,22,1,23,1,23,5,23,216,8,23,10,23,12,23,219,9,23,1,24,4,24,222,8,
      24,11,24,12,24,223,1,25,1,25,1,25,1,26,1,26,1,26,1,26,5,26,233,8,26,
      10,26,12,26,236,9,26,1,26,1,26,1,27,1,27,1,27,1,27,5,27,244,8,27,10,
      27,12,27,247,9,27,1,27,1,27,1,28,1,28,1,28,5,28,254,8,28,10,28,12,
      28,257,9,28,1,29,1,29,1,29,1,29,1,29,1,29,5,29,265,8,29,10,29,12,29,
      268,9,29,1,29,5,29,271,8,29,10,29,12,29,274,9,29,1,29,0,0,30,0,2,4,
      6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,50,
      52,54,56,58,0,8,1,0,8,9,4,0,2,2,4,6,8,8,10,10,1,0,14,15,2,0,8,8,10,
      11,1,0,16,17,2,0,8,8,10,12,2,0,8,8,10,10,1,0,10,10,290,0,65,1,0,0,
      0,2,75,1,0,0,0,4,86,1,0,0,0,6,90,1,0,0,0,8,93,1,0,0,0,10,97,1,0,0,
      0,12,101,1,0,0,0,14,108,1,0,0,0,16,110,1,0,0,0,18,112,1,0,0,0,20,120,
      1,0,0,0,22,146,1,0,0,0,24,152,1,0,0,0,26,154,1,0,0,0,28,167,1,0,0,
      0,30,170,1,0,0,0,32,174,1,0,0,0,34,177,1,0,0,0,36,181,1,0,0,0,38,193,
      1,0,0,0,40,196,1,0,0,0,42,202,1,0,0,0,44,204,1,0,0,0,46,213,1,0,0,
      0,48,221,1,0,0,0,50,225,1,0,0,0,52,234,1,0,0,0,54,245,1,0,0,0,56,250,
      1,0,0,0,58,258,1,0,0,0,60,61,5,1,0,0,61,62,3,20,10,0,62,63,5,2,0,0,
      63,66,1,0,0,0,64,66,3,20,10,0,65,60,1,0,0,0,65,64,1,0,0,0,66,70,1,
      0,0,0,67,69,7,0,0,0,68,67,1,0,0,0,69,72,1,0,0,0,70,68,1,0,0,0,70,71,
      1,0,0,0,71,73,1,0,0,0,72,70,1,0,0,0,73,74,5,0,0,1,74,1,1,0,0,0,75,
      79,3,10,5,0,76,78,3,4,2,0,77,76,1,0,0,0,78,81,1,0,0,0,79,77,1,0,0,
      0,79,80,1,0,0,0,80,83,1,0,0,0,81,79,1,0,0,0,82,84,3,6,3,0,83,82,1,
      0,0,0,83,84,1,0,0,0,84,3,1,0,0,0,85,87,3,8,4,0,86,85,1,0,0,0,86,87,
      1,0,0,0,87,88,1,0,0,0,88,89,3,14,7,0,89,5,1,0,0,0,90,91,3,8,4,0,91,
      7,1,0,0,0,92,94,8,1,0,0,93,92,1,0,0,0,94,95,1,0,0,0,95,93,1,0,0,0,
      95,96,1,0,0,0,96,9,1,0,0,0,97,98,5,10,0,0,98,99,3,12,6,0,99,100,5,
      11,0,0,100,11,1,0,0,0,101,102,7,2,0,0,102,103,5,3,0,0,103,104,7,2,
      0,0,104,13,1,0,0,0,105,109,5,4,0,0,106,109,3,16,8,0,107,109,3,18,9,
      0,108,105,1,0,0,0,108,106,1,0,0,0,108,107,1,0,0,0,109,15,1,0,0,0,110,
      111,5,5,0,0,111,17,1,0,0,0,112,113,5,6,0,0,113,19,1,0,0,0,114,116,
      3,22,11,0,115,114,1,0,0,0,115,116,1,0,0,0,116,117,1,0,0,0,117,119,
      5,8,0,0,118,115,1,0,0,0,119,122,1,0,0,0,120,118,1,0,0,0,120,121,1,
      0,0,0,121,124,1,0,0,0,122,120,1,0,0,0,123,125,3,22,11,0,124,123,1,
      0,0,0,124,125,1,0,0,0,125,21,1,0,0,0,126,147,5,9,0,0,127,129,5,9,0,
      0,128,127,1,0,0,0,128,129,1,0,0,0,129,130,1,0,0,0,130,140,3,24,12,
      0,131,133,5,9,0,0,132,131,1,0,0,0,132,133,1,0,0,0,133,136,1,0,0,0,
      134,137,3,38,19,0,135,137,3,42,21,0,136,134,1,0,0,0,136,135,1,0,0,
      0,137,139,1,0,0,0,138,132,1,0,0,0,139,142,1,0,0,0,140,138,1,0,0,0,
      140,141,1,0,0,0,141,144,1,0,0,0,142,140,1,0,0,0,143,145,5,9,0,0,144,
      143,1,0,0,0,144,145,1,0,0,0,145,147,1,0,0,0,146,126,1,0,0,0,146,128,
      1,0,0,0,147,23,1,0,0,0,148,153,3,26,13,0,149,153,3,2,1,0,150,153,3,
      42,21,0,151,153,3,48,24,0,152,148,1,0,0,0,152,149,1,0,0,0,152,150,
      1,0,0,0,152,151,1,0,0,0,153,25,1,0,0,0,154,155,5,10,0,0,155,156,3,
      34,17,0,156,157,5,12,0,0,157,158,3,28,14,0,158,160,5,11,0,0,159,161,
      3,40,20,0,160,159,1,0,0,0,160,161,1,0,0,0,161,27,1,0,0,0,162,166,8,
      3,0,0,163,166,3,36,18,0,164,166,3,30,15,0,165,162,1,0,0,0,165,163,
      1,0,0,0,165,164,1,0,0,0,166,169,1,0,0,0,167,165,1,0,0,0,167,168,1,
      0,0,0,168,29,1,0,0,0,169,167,1,0,0,0,170,171,5,10,0,0,171,172,3,32,
      16,0,172,173,5,11,0,0,173,31,1,0,0,0,174,175,7,2,0,0,175,33,1,0,0,
      0,176,178,3,32,16,0,177,176,1,0,0,0,177,178,1,0,0,0,178,179,1,0,0,
      0,179,180,5,16,0,0,180,35,1,0,0,0,181,182,5,10,0,0,182,186,7,4,0,0,
      183,185,8,5,0,0,184,183,1,0,0,0,185,188,1,0,0,0,186,184,1,0,0,0,186,
      187,1,0,0,0,187,189,1,0,0,0,188,186,1,0,0,0,189,190,5,11,0,0,190,37,
      1,0,0,0,191,194,3,26,13,0,192,194,3,2,1,0,193,191,1,0,0,0,193,192,
      1,0,0,0,194,39,1,0,0,0,195,197,5,11,0,0,196,195,1,0,0,0,197,198,1,
      0,0,0,198,196,1,0,0,0,198,199,1,0,0,0,199,41,1,0,0,0,200,203,3,44,
      22,0,201,203,3,46,23,0,202,200,1,0,0,0,202,201,1,0,0,0,203,43,1,0,
      0,0,204,209,5,10,0,0,205,206,3,34,17,0,206,207,5,12,0,0,207,210,1,
      0,0,0,208,210,3,12,6,0,209,205,1,0,0,0,209,208,1,0,0,0,210,211,1,0,
      0,0,211,212,3,28,14,0,212,45,1,0,0,0,213,217,5,10,0,0,214,216,8,6,
      0,0,215,214,1,0,0,0,216,219,1,0,0,0,217,215,1,0,0,0,217,218,1,0,0,
      0,218,47,1,0,0,0,219,217,1,0,0,0,220,222,8,6,0,0,221,220,1,0,0,0,222,
      223,1,0,0,0,223,221,1,0,0,0,223,224,1,0,0,0,224,49,1,0,0,0,225,226,
      3,20,10,0,226,227,5,0,0,1,227,51,1,0,0,0,228,233,3,26,13,0,229,233,
      3,56,28,0,230,233,3,42,21,0,231,233,8,7,0,0,232,228,1,0,0,0,232,229,
      1,0,0,0,232,230,1,0,0,0,232,231,1,0,0,0,233,236,1,0,0,0,234,232,1,
      0,0,0,234,235,1,0,0,0,235,237,1,0,0,0,236,234,1,0,0,0,237,238,5,0,
      0,1,238,53,1,0,0,0,239,244,3,2,1,0,240,244,3,58,29,0,241,244,3,42,
      21,0,242,244,8,7,0,0,243,239,1,0,0,0,243,240,1,0,0,0,243,241,1,0,0,
      0,243,242,1,0,0,0,244,247,1,0,0,0,245,243,1,0,0,0,245,246,1,0,0,0,
      246,248,1,0,0,0,247,245,1,0,0,0,248,249,5,0,0,1,249,55,1,0,0,0,250,
      251,5,10,0,0,251,255,3,32,16,0,252,254,8,6,0,0,253,252,1,0,0,0,254,
      257,1,0,0,0,255,253,1,0,0,0,255,256,1,0,0,0,256,57,1,0,0,0,257,255,
      1,0,0,0,258,259,5,10,0,0,259,260,3,34,17,0,260,266,5,12,0,0,261,265,
      8,3,0,0,262,265,3,36,18,0,263,265,3,30,15,0,264,261,1,0,0,0,264,262,
      1,0,0,0,264,263,1,0,0,0,265,268,1,0,0,0,266,264,1,0,0,0,266,267,1,
      0,0,0,267,272,1,0,0,0,268,266,1,0,0,0,269,271,5,11,0,0,270,269,1,0,
      0,0,271,274,1,0,0,0,272,270,1,0,0,0,272,273,1,0,0,0,273,59,1,0,0,0,
      274,272,1,0,0,0,36,65,70,79,83,86,95,108,115,120,124,128,132,136,140,
      144,146,152,160,165,167,177,186,193,198,202,209,217,223,232,234,243,
      245,255,264,266,272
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
  MetadataKeyContext? key;
  TerminalNode? TAG_OPEN() => getToken(QRCParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(QRCParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(QRCParser.TOKEN_TAG_CLOSE, 0);
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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

class MetadataKeyContext extends ParserRuleContext {
  TerminalNode? ID_KEY() => getToken(QRCParser.TOKEN_ID_KEY, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  MetadataKeyContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataKey;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is QRCParserVisitor<T>) {
     return visitor.visitMetadataKey(this);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
