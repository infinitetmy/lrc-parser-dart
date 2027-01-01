// Generated from grammars/krc/KRCParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'KRCParserVisitor.dart';
import 'KRCParserBaseVisitor.dart';
const int RULE_krcFile = 0, RULE_timedLine = 1, RULE_word = 2, RULE_untimedText = 3,
          RULE_wordText = 4, RULE_timeTag = 5, RULE_clockFields = 6, RULE_wordTime = 7,
          RULE_missingWordClose = 8, RULE_incompleteWordTag = 9, RULE_lines = 10,
          RULE_line = 11, RULE_entry = 12, RULE_idLine = 13, RULE_idValue = 14,
          RULE_numericAnnotation = 15, RULE_number = 16, RULE_metadataKey = 17,
          RULE_annotation = 18, RULE_mergedLine = 19, RULE_extraClosingBracket = 20,
          RULE_brokenTag = 21, RULE_missingClosingBracket = 22, RULE_incompleteTag = 23,
          RULE_unexpectedText = 24, RULE_document = 25, RULE_metadataDocument = 26,
          RULE_lyricsDocument = 27, RULE_skippedClock = 28, RULE_skippedId = 29;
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
    'number', 'metadataKey', 'annotation', 'mergedLine', 'extraClosingBracket',
    'brokenTag', 'missingClosingBracket', 'incompleteTag', 'unexpectedText',
    'document', 'metadataDocument', 'lyricsDocument', 'skippedClock', 'skippedId'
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
      state = 60;
      lines();
      state = 61;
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
      state = 63;
      timeTag();
      state = 65;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        state = 64;
        untimedText();
        break;
      }
      state = 70;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 67;
          word();
        }
        state = 72;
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
      state = 73;
      wordTime();
      state = 75;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 2, context)) {
      case 1:
        state = 74;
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
      state = 77;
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
      state = 80;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 79;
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
        state = 82;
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
      state = 84;
      match(TOKEN_TAG_OPEN);
      state = 85;
      clockFields();
      state = 86;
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
      state = 88;
      _localctx.startMs = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.startMs = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 89;
      match(TOKEN_COMMA);
      state = 90;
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
      state = 95;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_WORD_TIME:
        enterOuterAlt(_localctx, 1);
        state = 92;
        match(TOKEN_WORD_TIME);
        break;
      case TOKEN_UNCLOSED_WORD:
        enterOuterAlt(_localctx, 2);
        state = 93;
        missingWordClose();
        break;
      case TOKEN_PARTIAL_WORD:
        enterOuterAlt(_localctx, 3);
        state = 94;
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
      state = 97;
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
      state = 99;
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
      state = 107;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 102;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65470) != 0)) {
            state = 101;
            line();
          }

          state = 104;
          match(TOKEN_NEWLINE);
        }
        state = 109;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      }
      state = 111;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65470) != 0)) {
        state = 110;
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
      state = 133;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 13, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 113;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 115;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 8, context)) {
        case 1:
          state = 114;
          match(TOKEN_SPACE);
          break;
        }
        state = 117;
        entry();
        state = 127;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 119;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 118;
              match(TOKEN_SPACE);
            }

            state = 123;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
            case 1:
              state = 121;
              mergedLine();
              break;
            case 2:
              state = 122;
              brokenTag();
              break;
            }
          }
          state = 129;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        }
        state = 131;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 130;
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
      state = 139;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 14, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 135;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 136;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 137;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 138;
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
      state = 141;
      match(TOKEN_TAG_OPEN);
      state = 142;
      _localctx.key = metadataKey();
      state = 143;
      match(TOKEN_COLON);
      state = 144;
      idValue();
      state = 145;
      match(TOKEN_TAG_CLOSE);
      state = 147;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 15, context)) {
      case 1:
        state = 146;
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
      state = 154;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 17, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 152;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 16, context)) {
          case 1:
            state = 149;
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
            state = 150;
            annotation();
            break;
          case 3:
            state = 151;
            numericAnnotation();
            break;
          }
        }
        state = 156;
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
      state = 157;
      match(TOKEN_TAG_OPEN);
      state = 158;
      number();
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

  NumberContext number() {
    dynamic _localctx = NumberContext(context, state);
    enterRule(_localctx, 32, RULE_number);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 161;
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
      state = 164;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
        state = 163;
        number();
      }

      state = 166;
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
      state = 168;
      match(TOKEN_TAG_OPEN);
      state = 169;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 173;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 63678) != 0)) {
        state = 170;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 1856) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 175;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 176;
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
      state = 180;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 20, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 178;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 179;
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
      state = 183;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 182;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 185;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 21, context);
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
      state = 189;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 22, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 187;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 188;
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
      state = 191;
      match(TOKEN_TAG_OPEN);
      state = 196;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 23, context)) {
      case 1:
        state = 192;
        metadataKey();
        state = 193;
        match(TOKEN_COLON);
        break;
      case 2:
        state = 195;
        clockFields();
        break;
      }
      state = 198;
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
      state = 200;
      match(TOKEN_TAG_OPEN);
      state = 204;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 24, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 201;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 206;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 24, context);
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
      state = 208;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 207;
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
        state = 210;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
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
      state = 212;
      lines();
      state = 213;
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
      state = 221;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65534) != 0)) {
        state = 219;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 26, context)) {
        case 1:
          state = 215;
          idLine();
          break;
        case 2:
          state = 216;
          skippedClock();
          break;
        case 3:
          state = 217;
          brokenTag();
          break;
        case 4:
          state = 218;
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
        state = 223;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 224;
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
      state = 232;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 65534) != 0)) {
        state = 230;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 28, context)) {
        case 1:
          state = 226;
          timedLine();
          break;
        case 2:
          state = 227;
          skippedId();
          break;
        case 3:
          state = 228;
          brokenTag();
          break;
        case 4:
          state = 229;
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
        state = 234;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 235;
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
      state = 237;
      match(TOKEN_TAG_OPEN);
      state = 238;
      number();
      state = 242;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 30, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 239;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 244;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 30, context);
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
      state = 245;
      match(TOKEN_TAG_OPEN);
      state = 246;
      metadataKey();
      state = 247;
      match(TOKEN_COLON);
      state = 253;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 32, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 251;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 31, context)) {
          case 1:
            state = 248;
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
            state = 249;
            annotation();
            break;
          case 3:
            state = 250;
            numericAnnotation();
            break;
          }
        }
        state = 255;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 32, context);
      }
      state = 259;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 33, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 256;
          match(TOKEN_TAG_CLOSE);
        }
        state = 261;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 33, context);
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
      4,1,15,263,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,1,0,1,0,1,0,1,1,1,1,3,1,66,8,1,1,1,5,1,69,8,
      1,10,1,12,1,72,9,1,1,2,1,2,3,2,76,8,2,1,3,1,3,1,4,4,4,81,8,4,11,4,
      12,4,82,1,5,1,5,1,5,1,5,1,6,1,6,1,6,1,6,1,7,1,7,1,7,3,7,96,8,7,1,8,
      1,8,1,9,1,9,1,10,3,10,103,8,10,1,10,5,10,106,8,10,10,10,12,10,109,
      9,10,1,10,3,10,112,8,10,1,11,1,11,3,11,116,8,11,1,11,1,11,3,11,120,
      8,11,1,11,1,11,3,11,124,8,11,5,11,126,8,11,10,11,12,11,129,9,11,1,
      11,3,11,132,8,11,3,11,134,8,11,1,12,1,12,1,12,1,12,3,12,140,8,12,1,
      13,1,13,1,13,1,13,1,13,1,13,3,13,148,8,13,1,14,1,14,1,14,5,14,153,
      8,14,10,14,12,14,156,9,14,1,15,1,15,1,15,1,15,1,16,1,16,1,17,3,17,
      165,8,17,1,17,1,17,1,18,1,18,1,18,5,18,172,8,18,10,18,12,18,175,9,
      18,1,18,1,18,1,19,1,19,3,19,181,8,19,1,20,4,20,184,8,20,11,20,12,20,
      185,1,21,1,21,3,21,190,8,21,1,22,1,22,1,22,1,22,1,22,3,22,197,8,22,
      1,22,1,22,1,23,1,23,5,23,203,8,23,10,23,12,23,206,9,23,1,24,4,24,209,
      8,24,11,24,12,24,210,1,25,1,25,1,25,1,26,1,26,1,26,1,26,5,26,220,8,
      26,10,26,12,26,223,9,26,1,26,1,26,1,27,1,27,1,27,1,27,5,27,231,8,27,
      10,27,12,27,234,9,27,1,27,1,27,1,28,1,28,1,28,5,28,241,8,28,10,28,
      12,28,244,9,28,1,29,1,29,1,29,1,29,1,29,1,29,5,29,252,8,29,10,29,12,
      29,255,9,29,1,29,5,29,258,8,29,10,29,12,29,261,9,29,1,29,0,0,30,0,
      2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,
      50,52,54,56,58,0,7,3,0,2,4,6,6,8,8,1,0,12,13,2,0,6,6,8,9,1,0,14,15,
      2,0,6,6,8,10,2,0,6,6,8,8,1,0,8,8,275,0,60,1,0,0,0,2,63,1,0,0,0,4,73,
      1,0,0,0,6,77,1,0,0,0,8,80,1,0,0,0,10,84,1,0,0,0,12,88,1,0,0,0,14,95,
      1,0,0,0,16,97,1,0,0,0,18,99,1,0,0,0,20,107,1,0,0,0,22,133,1,0,0,0,
      24,139,1,0,0,0,26,141,1,0,0,0,28,154,1,0,0,0,30,157,1,0,0,0,32,161,
      1,0,0,0,34,164,1,0,0,0,36,168,1,0,0,0,38,180,1,0,0,0,40,183,1,0,0,
      0,42,189,1,0,0,0,44,191,1,0,0,0,46,200,1,0,0,0,48,208,1,0,0,0,50,212,
      1,0,0,0,52,221,1,0,0,0,54,232,1,0,0,0,56,237,1,0,0,0,58,245,1,0,0,
      0,60,61,3,20,10,0,61,62,5,0,0,1,62,1,1,0,0,0,63,65,3,10,5,0,64,66,
      3,6,3,0,65,64,1,0,0,0,65,66,1,0,0,0,66,70,1,0,0,0,67,69,3,4,2,0,68,
      67,1,0,0,0,69,72,1,0,0,0,70,68,1,0,0,0,70,71,1,0,0,0,71,3,1,0,0,0,
      72,70,1,0,0,0,73,75,3,14,7,0,74,76,3,8,4,0,75,74,1,0,0,0,75,76,1,0,
      0,0,76,5,1,0,0,0,77,78,3,8,4,0,78,7,1,0,0,0,79,81,8,0,0,0,80,79,1,
      0,0,0,81,82,1,0,0,0,82,80,1,0,0,0,82,83,1,0,0,0,83,9,1,0,0,0,84,85,
      5,8,0,0,85,86,3,12,6,0,86,87,5,9,0,0,87,11,1,0,0,0,88,89,7,1,0,0,89,
      90,5,1,0,0,90,91,7,1,0,0,91,13,1,0,0,0,92,96,5,2,0,0,93,96,3,16,8,
      0,94,96,3,18,9,0,95,92,1,0,0,0,95,93,1,0,0,0,95,94,1,0,0,0,96,15,1,
      0,0,0,97,98,5,3,0,0,98,17,1,0,0,0,99,100,5,4,0,0,100,19,1,0,0,0,101,
      103,3,22,11,0,102,101,1,0,0,0,102,103,1,0,0,0,103,104,1,0,0,0,104,
      106,5,6,0,0,105,102,1,0,0,0,106,109,1,0,0,0,107,105,1,0,0,0,107,108,
      1,0,0,0,108,111,1,0,0,0,109,107,1,0,0,0,110,112,3,22,11,0,111,110,
      1,0,0,0,111,112,1,0,0,0,112,21,1,0,0,0,113,134,5,7,0,0,114,116,5,7,
      0,0,115,114,1,0,0,0,115,116,1,0,0,0,116,117,1,0,0,0,117,127,3,24,12,
      0,118,120,5,7,0,0,119,118,1,0,0,0,119,120,1,0,0,0,120,123,1,0,0,0,
      121,124,3,38,19,0,122,124,3,42,21,0,123,121,1,0,0,0,123,122,1,0,0,
      0,124,126,1,0,0,0,125,119,1,0,0,0,126,129,1,0,0,0,127,125,1,0,0,0,
      127,128,1,0,0,0,128,131,1,0,0,0,129,127,1,0,0,0,130,132,5,7,0,0,131,
      130,1,0,0,0,131,132,1,0,0,0,132,134,1,0,0,0,133,113,1,0,0,0,133,115,
      1,0,0,0,134,23,1,0,0,0,135,140,3,26,13,0,136,140,3,2,1,0,137,140,3,
      42,21,0,138,140,3,48,24,0,139,135,1,0,0,0,139,136,1,0,0,0,139,137,
      1,0,0,0,139,138,1,0,0,0,140,25,1,0,0,0,141,142,5,8,0,0,142,143,3,34,
      17,0,143,144,5,10,0,0,144,145,3,28,14,0,145,147,5,9,0,0,146,148,3,
      40,20,0,147,146,1,0,0,0,147,148,1,0,0,0,148,27,1,0,0,0,149,153,8,2,
      0,0,150,153,3,36,18,0,151,153,3,30,15,0,152,149,1,0,0,0,152,150,1,
      0,0,0,152,151,1,0,0,0,153,156,1,0,0,0,154,152,1,0,0,0,154,155,1,0,
      0,0,155,29,1,0,0,0,156,154,1,0,0,0,157,158,5,8,0,0,158,159,3,32,16,
      0,159,160,5,9,0,0,160,31,1,0,0,0,161,162,7,1,0,0,162,33,1,0,0,0,163,
      165,3,32,16,0,164,163,1,0,0,0,164,165,1,0,0,0,165,166,1,0,0,0,166,
      167,5,14,0,0,167,35,1,0,0,0,168,169,5,8,0,0,169,173,7,3,0,0,170,172,
      8,4,0,0,171,170,1,0,0,0,172,175,1,0,0,0,173,171,1,0,0,0,173,174,1,
      0,0,0,174,176,1,0,0,0,175,173,1,0,0,0,176,177,5,9,0,0,177,37,1,0,0,
      0,178,181,3,26,13,0,179,181,3,2,1,0,180,178,1,0,0,0,180,179,1,0,0,
      0,181,39,1,0,0,0,182,184,5,9,0,0,183,182,1,0,0,0,184,185,1,0,0,0,185,
      183,1,0,0,0,185,186,1,0,0,0,186,41,1,0,0,0,187,190,3,44,22,0,188,190,
      3,46,23,0,189,187,1,0,0,0,189,188,1,0,0,0,190,43,1,0,0,0,191,196,5,
      8,0,0,192,193,3,34,17,0,193,194,5,10,0,0,194,197,1,0,0,0,195,197,3,
      12,6,0,196,192,1,0,0,0,196,195,1,0,0,0,197,198,1,0,0,0,198,199,3,28,
      14,0,199,45,1,0,0,0,200,204,5,8,0,0,201,203,8,5,0,0,202,201,1,0,0,
      0,203,206,1,0,0,0,204,202,1,0,0,0,204,205,1,0,0,0,205,47,1,0,0,0,206,
      204,1,0,0,0,207,209,8,5,0,0,208,207,1,0,0,0,209,210,1,0,0,0,210,208,
      1,0,0,0,210,211,1,0,0,0,211,49,1,0,0,0,212,213,3,20,10,0,213,214,5,
      0,0,1,214,51,1,0,0,0,215,220,3,26,13,0,216,220,3,56,28,0,217,220,3,
      42,21,0,218,220,8,6,0,0,219,215,1,0,0,0,219,216,1,0,0,0,219,217,1,
      0,0,0,219,218,1,0,0,0,220,223,1,0,0,0,221,219,1,0,0,0,221,222,1,0,
      0,0,222,224,1,0,0,0,223,221,1,0,0,0,224,225,5,0,0,1,225,53,1,0,0,0,
      226,231,3,2,1,0,227,231,3,58,29,0,228,231,3,42,21,0,229,231,8,6,0,
      0,230,226,1,0,0,0,230,227,1,0,0,0,230,228,1,0,0,0,230,229,1,0,0,0,
      231,234,1,0,0,0,232,230,1,0,0,0,232,233,1,0,0,0,233,235,1,0,0,0,234,
      232,1,0,0,0,235,236,5,0,0,1,236,55,1,0,0,0,237,238,5,8,0,0,238,242,
      3,32,16,0,239,241,8,5,0,0,240,239,1,0,0,0,241,244,1,0,0,0,242,240,
      1,0,0,0,242,243,1,0,0,0,243,57,1,0,0,0,244,242,1,0,0,0,245,246,5,8,
      0,0,246,247,3,34,17,0,247,253,5,10,0,0,248,252,8,2,0,0,249,252,3,36,
      18,0,250,252,3,30,15,0,251,248,1,0,0,0,251,249,1,0,0,0,251,250,1,0,
      0,0,252,255,1,0,0,0,253,251,1,0,0,0,253,254,1,0,0,0,254,259,1,0,0,
      0,255,253,1,0,0,0,256,258,5,9,0,0,257,256,1,0,0,0,258,261,1,0,0,0,
      259,257,1,0,0,0,259,260,1,0,0,0,260,59,1,0,0,0,261,259,1,0,0,0,34,
      65,70,75,82,95,102,107,111,115,119,123,127,131,133,139,147,152,154,
      164,173,180,185,189,196,204,210,219,221,230,232,242,251,253,259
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
  MetadataKeyContext? key;
  TerminalNode? TAG_OPEN() => getToken(KRCParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(KRCParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(KRCParser.TOKEN_TAG_CLOSE, 0);
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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

class MetadataKeyContext extends ParserRuleContext {
  TerminalNode? ID_KEY() => getToken(KRCParser.TOKEN_ID_KEY, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  MetadataKeyContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataKey;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is KRCParserVisitor<T>) {
     return visitor.visitMetadataKey(this);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
