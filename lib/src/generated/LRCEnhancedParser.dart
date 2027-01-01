// Generated from grammars/lrc/LRCEnhancedParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'LRCEnhancedParserVisitor.dart';
import 'LRCEnhancedParserBaseVisitor.dart';
const int RULE_timedLine = 0, RULE_wordLevelTimeLine = 1, RULE_repeatedTimeTag = 2,
          RULE_subtimeTag = 3, RULE_lyrics = 4, RULE_missingWordClose = 5,
          RULE_incompleteWordTag = 6, RULE_lrcFile = 7, RULE_idSection = 8,
          RULE_timeSection = 9, RULE_emptyContentTimeLine = 10, RULE_lineLevelTimeLine = 11,
          RULE_timeTag = 12, RULE_clockFields = 13, RULE_lyrics1 = 14, RULE_lyrics2 = 15,
          RULE_lineText = 16, RULE_lines = 17, RULE_line = 18, RULE_entry = 19,
          RULE_idLine = 20, RULE_idValue = 21, RULE_numericAnnotation = 22,
          RULE_number = 23, RULE_annotation = 24, RULE_mergedLine = 25,
          RULE_extraClosingBracket = 26, RULE_brokenTag = 27, RULE_missingClosingBracket = 28,
          RULE_incompleteTag = 29, RULE_unexpectedText = 30;
class LRCEnhancedParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_SUB_TIME_TAG_OPEN = 1, TOKEN_SUB_TIME_TAG_CLOSE = 2,
                   TOKEN_BOM = 3, TOKEN_NEWLINE = 4, TOKEN_SPACE = 5, TOKEN_TAG_OPEN = 6,
                   TOKEN_TAG_CLOSE = 7, TOKEN_COLON = 8, TOKEN_DOT = 9,
                   TOKEN_DIGIT = 10, TOKEN_TIME_NUM = 11, TOKEN_ID_KEY = 12,
                   TOKEN_LYRICS_TEXT = 13;

  @override
  final List<String> ruleNames = [
    'timedLine', 'wordLevelTimeLine', 'repeatedTimeTag', 'subtimeTag', 'lyrics',
    'missingWordClose', 'incompleteWordTag', 'lrcFile', 'idSection', 'timeSection',
    'emptyContentTimeLine', 'lineLevelTimeLine', 'timeTag', 'clockFields',
    'lyrics1', 'lyrics2', 'lineText', 'lines', 'line', 'entry', 'idLine',
    'idValue', 'numericAnnotation', 'number', 'annotation', 'mergedLine',
    'extraClosingBracket', 'brokenTag', 'missingClosingBracket', 'incompleteTag',
    'unexpectedText'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "'<'", "'>'", "'\\uFEFF'", null, null, "'['", "']'", "':'",
      "'.'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "SUB_TIME_TAG_OPEN", "SUB_TIME_TAG_CLOSE", "BOM", "NEWLINE",
      "SPACE", "TAG_OPEN", "TAG_CLOSE", "COLON", "DOT", "DIGIT", "TIME_NUM",
      "ID_KEY", "LYRICS_TEXT"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'LRCEnhancedParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  LRCEnhancedParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  TimedLineContext timedLine() {
    dynamic _localctx = TimedLineContext(context, state);
    enterRule(_localctx, 0, RULE_timedLine);
    try {
      state = 65;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 62;
        wordLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 63;
        lineLevelTimeLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 64;
        emptyContentTimeLine();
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

  WordLevelTimeLineContext wordLevelTimeLine() {
    dynamic _localctx = WordLevelTimeLineContext(context, state);
    enterRule(_localctx, 2, RULE_wordLevelTimeLine);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 67;
      timeTag();
      state = 74;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 69;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 68;
            match(TOKEN_SPACE);
          }

          state = 71;
          repeatedTimeTag();
        }
        state = 76;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      }
      state = 84;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 4, context)) {
      case 1:
        state = 77;
        match(TOKEN_SPACE);
        break;
      case 2:
        state = 81;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 3, context);
        while (_alt != 1 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1 + 1) {
            state = 78;
            lyrics();
          }
          state = 83;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 3, context);
        }
        break;
      }
      state = 86;
      subtimeTag();
      state = 91;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 89;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 5, context)) {
          case 1:
            state = 87;
            subtimeTag();
            break;
          case 2:
            state = 88;
            lyrics();
            break;
          }
        }
        state = 93;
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

  RepeatedTimeTagContext repeatedTimeTag() {
    dynamic _localctx = RepeatedTimeTagContext(context, state);
    enterRule(_localctx, 4, RULE_repeatedTimeTag);
    try {
      enterOuterAlt(_localctx, 1);
      state = 94;
      timeTag();
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  SubtimeTagContext subtimeTag() {
    dynamic _localctx = SubtimeTagContext(context, state);
    enterRule(_localctx, 6, RULE_subtimeTag);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 96;
      match(TOKEN_SUB_TIME_TAG_OPEN);
      state = 97;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 98;
      match(TOKEN_COLON);
      state = 99;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 100;
      match(TOKEN_DOT);
      state = 101;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 102;
      match(TOKEN_SUB_TIME_TAG_CLOSE);
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  LyricsContext lyrics() {
    dynamic _localctx = LyricsContext(context, state);
    enterRule(_localctx, 8, RULE_lyrics);
    int _la;
    try {
      state = 109;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 7, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 104;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 82) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 105;
        annotation();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 106;
        missingWordClose();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 107;
        incompleteWordTag();
        break;
      case 5:
        enterOuterAlt(_localctx, 5);
        state = 108;
        match(TOKEN_SUB_TIME_TAG_OPEN);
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

  MissingWordCloseContext missingWordClose() {
    dynamic _localctx = MissingWordCloseContext(context, state);
    enterRule(_localctx, 10, RULE_missingWordClose);
    try {
      enterOuterAlt(_localctx, 1);
      state = 111;
      match(TOKEN_SUB_TIME_TAG_OPEN);
      state = 112;
      clockFields();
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
    enterRule(_localctx, 12, RULE_incompleteWordTag);
    int _la;
    try {
      int _alt;
      state = 134;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 11, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 114;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 116;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
          state = 115;
          number();
        }

        state = 118;
        match(TOKEN_COLON);
        state = 122;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 119;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 86) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
          }
          state = 124;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
        }
        state = 126;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
        case 1:
          state = 125;
          match(TOKEN_SUB_TIME_TAG_CLOSE);
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 128;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 129;
        number();
        state = 130;
        match(TOKEN_SUB_TIME_TAG_CLOSE);
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 132;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 133;
        match(TOKEN_TIME_NUM);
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

  LrcFileContext lrcFile() {
    dynamic _localctx = LrcFileContext(context, state);
    enterRule(_localctx, 14, RULE_lrcFile);
    try {
      enterOuterAlt(_localctx, 1);
      state = 136;
      lines();
      state = 137;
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

  IdSectionContext idSection() {
    dynamic _localctx = IdSectionContext(context, state);
    enterRule(_localctx, 16, RULE_idSection);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 142;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 139;
        match(TOKEN_NEWLINE);
        state = 144;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 159;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 16, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 146;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 145;
            match(TOKEN_SPACE);
          }

          state = 148;
          idLine();
          state = 150;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 149;
            match(TOKEN_SPACE);
          }

          state = 153;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 152;
            match(TOKEN_NEWLINE);
            state = 155;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 161;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 16, context);
      }
      state = 169;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 163;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 162;
          match(TOKEN_SPACE);
        }

        state = 165;
        idLine();
        state = 167;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 166;
          match(TOKEN_SPACE);
        }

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

  TimeSectionContext timeSection() {
    dynamic _localctx = TimeSectionContext(context, state);
    enterRule(_localctx, 18, RULE_timeSection);
    try {
      enterOuterAlt(_localctx, 1);
      state = 171;
      lines();
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  EmptyContentTimeLineContext emptyContentTimeLine() {
    dynamic _localctx = EmptyContentTimeLineContext(context, state);
    enterRule(_localctx, 20, RULE_emptyContentTimeLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 173;
      timeTag();
      state = 175;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 20, context)) {
      case 1:
        state = 174;
        match(TOKEN_SPACE);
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

  LineLevelTimeLineContext lineLevelTimeLine() {
    dynamic _localctx = LineLevelTimeLineContext(context, state);
    enterRule(_localctx, 22, RULE_lineLevelTimeLine);
    int _la;
    try {
      int _alt;
      state = 192;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 24, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 177;
        timeTag();
        state = 182;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 179;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 178;
              match(TOKEN_SPACE);
            }

            state = 181;
            timeTag();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 184;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 22, context);
        } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
        state = 187;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 23, context)) {
        case 1:
          state = 186;
          lyrics2();
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 189;
        timeTag();
        state = 190;
        lyrics1();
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

  TimeTagContext timeTag() {
    dynamic _localctx = TimeTagContext(context, state);
    enterRule(_localctx, 24, RULE_timeTag);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 194;
      match(TOKEN_TAG_OPEN);
      state = 195;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 196;
      match(TOKEN_COLON);
      state = 197;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 198;
      match(TOKEN_DOT);
      state = 199;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 200;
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
    enterRule(_localctx, 26, RULE_clockFields);
    try {
      enterOuterAlt(_localctx, 1);
      state = 202;
      number();
      state = 203;
      match(TOKEN_COLON);
      state = 204;
      number();
      state = 205;
      match(TOKEN_DOT);
      state = 206;
      number();
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  Lyrics1Context lyrics1() {
    dynamic _localctx = Lyrics1Context(context, state);
    enterRule(_localctx, 28, RULE_lyrics1);
    try {
      enterOuterAlt(_localctx, 1);
      state = 208;
      lineText();
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  Lyrics2Context lyrics2() {
    dynamic _localctx = Lyrics2Context(context, state);
    enterRule(_localctx, 30, RULE_lyrics2);
    try {
      enterOuterAlt(_localctx, 1);
      state = 210;
      lineText();
    } on RecognitionException catch (re) {
      _localctx.exception = re;
      errorHandler.reportError(this, re);
      errorHandler.recover(this, re);
    } finally {
      exitRule();
    }
    return _localctx;
  }

  LineTextContext lineText() {
    dynamic _localctx = LineTextContext(context, state);
    enterRule(_localctx, 32, RULE_lineText);
    try {
      int _alt;
      state = 224;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 212;
        extraClosingBracket();
        state = 216;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 213;
            lyrics();
          }
          state = 218;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 220;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 219;
            lyrics();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 222;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 26, context);
        } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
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

  LinesContext lines() {
    dynamic _localctx = LinesContext(context, state);
    enterRule(_localctx, 34, RULE_lines);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 232;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 227;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16366) != 0)) {
            state = 226;
            line();
          }

          state = 229;
          match(TOKEN_NEWLINE);
        }
        state = 234;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
      }
      state = 236;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16366) != 0)) {
        state = 235;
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
    enterRule(_localctx, 36, RULE_line);
    int _la;
    try {
      int _alt;
      state = 258;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 36, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 238;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 240;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 31, context)) {
        case 1:
          state = 239;
          match(TOKEN_SPACE);
          break;
        }
        state = 242;
        entry();
        state = 252;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 244;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 243;
              match(TOKEN_SPACE);
            }

            state = 248;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 33, context)) {
            case 1:
              state = 246;
              mergedLine();
              break;
            case 2:
              state = 247;
              brokenTag();
              break;
            }
          }
          state = 254;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
        }
        state = 256;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 255;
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
    enterRule(_localctx, 38, RULE_entry);
    try {
      state = 264;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 37, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 260;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 261;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 262;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 263;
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
    enterRule(_localctx, 40, RULE_idLine);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 266;
      match(TOKEN_TAG_OPEN);
      state = 267;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 268;
      match(TOKEN_COLON);
      state = 269;
      idValue();
      state = 270;
      match(TOKEN_TAG_CLOSE);
      state = 272;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_TAG_CLOSE) {
        state = 271;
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
    enterRule(_localctx, 42, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 279;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 40, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 277;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 39, context)) {
          case 1:
            state = 274;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 208) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 275;
            annotation();
            break;
          case 3:
            state = 276;
            numericAnnotation();
            break;
          }
        }
        state = 281;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 40, context);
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
    enterRule(_localctx, 44, RULE_numericAnnotation);
    try {
      enterOuterAlt(_localctx, 1);
      state = 282;
      match(TOKEN_TAG_OPEN);
      state = 283;
      number();
      state = 284;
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
    enterRule(_localctx, 46, RULE_number);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 286;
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
    enterRule(_localctx, 48, RULE_annotation);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 288;
      match(TOKEN_TAG_OPEN);
      state = 289;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 293;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 15918) != 0)) {
        state = 290;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 464) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 295;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 296;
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
    enterRule(_localctx, 50, RULE_mergedLine);
    try {
      state = 300;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 42, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 298;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 299;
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
    enterRule(_localctx, 52, RULE_extraClosingBracket);
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 303;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 302;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 305;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 43, context);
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
    enterRule(_localctx, 54, RULE_brokenTag);
    try {
      state = 309;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 44, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 307;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 308;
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
    enterRule(_localctx, 56, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 311;
      match(TOKEN_TAG_OPEN);
      state = 315;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 312;
        match(TOKEN_ID_KEY);
        state = 313;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 314;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 317;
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
    enterRule(_localctx, 58, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 319;
      match(TOKEN_TAG_OPEN);
      state = 323;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 46, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 320;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 325;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 46, context);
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
    enterRule(_localctx, 60, RULE_unexpectedText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 327;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 326;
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
        state = 329;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 47, context);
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
      4,1,13,332,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,2,30,7,30,1,0,1,0,1,0,3,0,66,8,0,1,1,1,1,3,
      1,70,8,1,1,1,5,1,73,8,1,10,1,12,1,76,9,1,1,1,1,1,5,1,80,8,1,10,1,12,
      1,83,9,1,3,1,85,8,1,1,1,1,1,1,1,5,1,90,8,1,10,1,12,1,93,9,1,1,2,1,
      2,1,3,1,3,1,3,1,3,1,3,1,3,1,3,1,3,1,4,1,4,1,4,1,4,1,4,3,4,110,8,4,
      1,5,1,5,1,5,1,6,1,6,3,6,117,8,6,1,6,1,6,5,6,121,8,6,10,6,12,6,124,
      9,6,1,6,3,6,127,8,6,1,6,1,6,1,6,1,6,1,6,1,6,3,6,135,8,6,1,7,1,7,1,
      7,1,8,5,8,141,8,8,10,8,12,8,144,9,8,1,8,3,8,147,8,8,1,8,1,8,3,8,151,
      8,8,1,8,4,8,154,8,8,11,8,12,8,155,5,8,158,8,8,10,8,12,8,161,9,8,1,
      8,3,8,164,8,8,1,8,1,8,3,8,168,8,8,3,8,170,8,8,1,9,1,9,1,10,1,10,3,
      10,176,8,10,1,11,1,11,3,11,180,8,11,1,11,4,11,183,8,11,11,11,12,11,
      184,1,11,3,11,188,8,11,1,11,1,11,1,11,3,11,193,8,11,1,12,1,12,1,12,
      1,12,1,12,1,12,1,12,1,12,1,13,1,13,1,13,1,13,1,13,1,13,1,14,1,14,1,
      15,1,15,1,16,1,16,5,16,215,8,16,10,16,12,16,218,9,16,1,16,4,16,221,
      8,16,11,16,12,16,222,3,16,225,8,16,1,17,3,17,228,8,17,1,17,5,17,231,
      8,17,10,17,12,17,234,9,17,1,17,3,17,237,8,17,1,18,1,18,3,18,241,8,
      18,1,18,1,18,3,18,245,8,18,1,18,1,18,3,18,249,8,18,5,18,251,8,18,10,
      18,12,18,254,9,18,1,18,3,18,257,8,18,3,18,259,8,18,1,19,1,19,1,19,
      1,19,3,19,265,8,19,1,20,1,20,1,20,1,20,1,20,1,20,3,20,273,8,20,1,21,
      1,21,1,21,5,21,278,8,21,10,21,12,21,281,9,21,1,22,1,22,1,22,1,22,1,
      23,1,23,1,24,1,24,1,24,5,24,292,8,24,10,24,12,24,295,9,24,1,24,1,24,
      1,25,1,25,3,25,301,8,25,1,26,4,26,304,8,26,11,26,12,26,305,1,27,1,
      27,3,27,310,8,27,1,28,1,28,1,28,1,28,3,28,316,8,28,1,28,1,28,1,29,
      1,29,5,29,322,8,29,10,29,12,29,325,9,29,1,30,4,30,328,8,30,11,30,12,
      30,329,1,30,1,81,0,31,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,
      34,36,38,40,42,44,46,48,50,52,54,56,58,60,0,7,1,0,10,11,3,0,1,1,4,
      4,6,6,3,0,1,2,4,4,6,6,2,0,4,4,6,7,1,0,12,13,2,0,4,4,6,8,2,0,4,4,6,
      6,356,0,65,1,0,0,0,2,67,1,0,0,0,4,94,1,0,0,0,6,96,1,0,0,0,8,109,1,
      0,0,0,10,111,1,0,0,0,12,134,1,0,0,0,14,136,1,0,0,0,16,142,1,0,0,0,
      18,171,1,0,0,0,20,173,1,0,0,0,22,192,1,0,0,0,24,194,1,0,0,0,26,202,
      1,0,0,0,28,208,1,0,0,0,30,210,1,0,0,0,32,224,1,0,0,0,34,232,1,0,0,
      0,36,258,1,0,0,0,38,264,1,0,0,0,40,266,1,0,0,0,42,279,1,0,0,0,44,282,
      1,0,0,0,46,286,1,0,0,0,48,288,1,0,0,0,50,300,1,0,0,0,52,303,1,0,0,
      0,54,309,1,0,0,0,56,311,1,0,0,0,58,319,1,0,0,0,60,327,1,0,0,0,62,66,
      3,2,1,0,63,66,3,22,11,0,64,66,3,20,10,0,65,62,1,0,0,0,65,63,1,0,0,
      0,65,64,1,0,0,0,66,1,1,0,0,0,67,74,3,24,12,0,68,70,5,5,0,0,69,68,1,
      0,0,0,69,70,1,0,0,0,70,71,1,0,0,0,71,73,3,4,2,0,72,69,1,0,0,0,73,76,
      1,0,0,0,74,72,1,0,0,0,74,75,1,0,0,0,75,84,1,0,0,0,76,74,1,0,0,0,77,
      85,5,5,0,0,78,80,3,8,4,0,79,78,1,0,0,0,80,83,1,0,0,0,81,82,1,0,0,0,
      81,79,1,0,0,0,82,85,1,0,0,0,83,81,1,0,0,0,84,77,1,0,0,0,84,81,1,0,
      0,0,85,86,1,0,0,0,86,91,3,6,3,0,87,90,3,6,3,0,88,90,3,8,4,0,89,87,
      1,0,0,0,89,88,1,0,0,0,90,93,1,0,0,0,91,89,1,0,0,0,91,92,1,0,0,0,92,
      3,1,0,0,0,93,91,1,0,0,0,94,95,3,24,12,0,95,5,1,0,0,0,96,97,5,1,0,0,
      97,98,7,0,0,0,98,99,5,8,0,0,99,100,7,0,0,0,100,101,5,9,0,0,101,102,
      7,0,0,0,102,103,5,2,0,0,103,7,1,0,0,0,104,110,8,1,0,0,105,110,3,48,
      24,0,106,110,3,10,5,0,107,110,3,12,6,0,108,110,5,1,0,0,109,104,1,0,
      0,0,109,105,1,0,0,0,109,106,1,0,0,0,109,107,1,0,0,0,109,108,1,0,0,
      0,110,9,1,0,0,0,111,112,5,1,0,0,112,113,3,26,13,0,113,11,1,0,0,0,114,
      116,5,1,0,0,115,117,3,46,23,0,116,115,1,0,0,0,116,117,1,0,0,0,117,
      118,1,0,0,0,118,122,5,8,0,0,119,121,8,2,0,0,120,119,1,0,0,0,121,124,
      1,0,0,0,122,120,1,0,0,0,122,123,1,0,0,0,123,126,1,0,0,0,124,122,1,
      0,0,0,125,127,5,2,0,0,126,125,1,0,0,0,126,127,1,0,0,0,127,135,1,0,
      0,0,128,129,5,1,0,0,129,130,3,46,23,0,130,131,5,2,0,0,131,135,1,0,
      0,0,132,133,5,1,0,0,133,135,5,11,0,0,134,114,1,0,0,0,134,128,1,0,0,
      0,134,132,1,0,0,0,135,13,1,0,0,0,136,137,3,34,17,0,137,138,5,0,0,1,
      138,15,1,0,0,0,139,141,5,4,0,0,140,139,1,0,0,0,141,144,1,0,0,0,142,
      140,1,0,0,0,142,143,1,0,0,0,143,159,1,0,0,0,144,142,1,0,0,0,145,147,
      5,5,0,0,146,145,1,0,0,0,146,147,1,0,0,0,147,148,1,0,0,0,148,150,3,
      40,20,0,149,151,5,5,0,0,150,149,1,0,0,0,150,151,1,0,0,0,151,153,1,
      0,0,0,152,154,5,4,0,0,153,152,1,0,0,0,154,155,1,0,0,0,155,153,1,0,
      0,0,155,156,1,0,0,0,156,158,1,0,0,0,157,146,1,0,0,0,158,161,1,0,0,
      0,159,157,1,0,0,0,159,160,1,0,0,0,160,169,1,0,0,0,161,159,1,0,0,0,
      162,164,5,5,0,0,163,162,1,0,0,0,163,164,1,0,0,0,164,165,1,0,0,0,165,
      167,3,40,20,0,166,168,5,5,0,0,167,166,1,0,0,0,167,168,1,0,0,0,168,
      170,1,0,0,0,169,163,1,0,0,0,169,170,1,0,0,0,170,17,1,0,0,0,171,172,
      3,34,17,0,172,19,1,0,0,0,173,175,3,24,12,0,174,176,5,5,0,0,175,174,
      1,0,0,0,175,176,1,0,0,0,176,21,1,0,0,0,177,182,3,24,12,0,178,180,5,
      5,0,0,179,178,1,0,0,0,179,180,1,0,0,0,180,181,1,0,0,0,181,183,3,24,
      12,0,182,179,1,0,0,0,183,184,1,0,0,0,184,182,1,0,0,0,184,185,1,0,0,
      0,185,187,1,0,0,0,186,188,3,30,15,0,187,186,1,0,0,0,187,188,1,0,0,
      0,188,193,1,0,0,0,189,190,3,24,12,0,190,191,3,28,14,0,191,193,1,0,
      0,0,192,177,1,0,0,0,192,189,1,0,0,0,193,23,1,0,0,0,194,195,5,6,0,0,
      195,196,7,0,0,0,196,197,5,8,0,0,197,198,7,0,0,0,198,199,5,9,0,0,199,
      200,7,0,0,0,200,201,5,7,0,0,201,25,1,0,0,0,202,203,3,46,23,0,203,204,
      5,8,0,0,204,205,3,46,23,0,205,206,5,9,0,0,206,207,3,46,23,0,207,27,
      1,0,0,0,208,209,3,32,16,0,209,29,1,0,0,0,210,211,3,32,16,0,211,31,
      1,0,0,0,212,216,3,52,26,0,213,215,3,8,4,0,214,213,1,0,0,0,215,218,
      1,0,0,0,216,214,1,0,0,0,216,217,1,0,0,0,217,225,1,0,0,0,218,216,1,
      0,0,0,219,221,3,8,4,0,220,219,1,0,0,0,221,222,1,0,0,0,222,220,1,0,
      0,0,222,223,1,0,0,0,223,225,1,0,0,0,224,212,1,0,0,0,224,220,1,0,0,
      0,225,33,1,0,0,0,226,228,3,36,18,0,227,226,1,0,0,0,227,228,1,0,0,0,
      228,229,1,0,0,0,229,231,5,4,0,0,230,227,1,0,0,0,231,234,1,0,0,0,232,
      230,1,0,0,0,232,233,1,0,0,0,233,236,1,0,0,0,234,232,1,0,0,0,235,237,
      3,36,18,0,236,235,1,0,0,0,236,237,1,0,0,0,237,35,1,0,0,0,238,259,5,
      5,0,0,239,241,5,5,0,0,240,239,1,0,0,0,240,241,1,0,0,0,241,242,1,0,
      0,0,242,252,3,38,19,0,243,245,5,5,0,0,244,243,1,0,0,0,244,245,1,0,
      0,0,245,248,1,0,0,0,246,249,3,50,25,0,247,249,3,54,27,0,248,246,1,
      0,0,0,248,247,1,0,0,0,249,251,1,0,0,0,250,244,1,0,0,0,251,254,1,0,
      0,0,252,250,1,0,0,0,252,253,1,0,0,0,253,256,1,0,0,0,254,252,1,0,0,
      0,255,257,5,5,0,0,256,255,1,0,0,0,256,257,1,0,0,0,257,259,1,0,0,0,
      258,238,1,0,0,0,258,240,1,0,0,0,259,37,1,0,0,0,260,265,3,40,20,0,261,
      265,3,0,0,0,262,265,3,54,27,0,263,265,3,60,30,0,264,260,1,0,0,0,264,
      261,1,0,0,0,264,262,1,0,0,0,264,263,1,0,0,0,265,39,1,0,0,0,266,267,
      5,6,0,0,267,268,5,12,0,0,268,269,5,8,0,0,269,270,3,42,21,0,270,272,
      5,7,0,0,271,273,3,52,26,0,272,271,1,0,0,0,272,273,1,0,0,0,273,41,1,
      0,0,0,274,278,8,3,0,0,275,278,3,48,24,0,276,278,3,44,22,0,277,274,
      1,0,0,0,277,275,1,0,0,0,277,276,1,0,0,0,278,281,1,0,0,0,279,277,1,
      0,0,0,279,280,1,0,0,0,280,43,1,0,0,0,281,279,1,0,0,0,282,283,5,6,0,
      0,283,284,3,46,23,0,284,285,5,7,0,0,285,45,1,0,0,0,286,287,7,0,0,0,
      287,47,1,0,0,0,288,289,5,6,0,0,289,293,7,4,0,0,290,292,8,5,0,0,291,
      290,1,0,0,0,292,295,1,0,0,0,293,291,1,0,0,0,293,294,1,0,0,0,294,296,
      1,0,0,0,295,293,1,0,0,0,296,297,5,7,0,0,297,49,1,0,0,0,298,301,3,40,
      20,0,299,301,3,0,0,0,300,298,1,0,0,0,300,299,1,0,0,0,301,51,1,0,0,
      0,302,304,5,7,0,0,303,302,1,0,0,0,304,305,1,0,0,0,305,303,1,0,0,0,
      305,306,1,0,0,0,306,53,1,0,0,0,307,310,3,56,28,0,308,310,3,58,29,0,
      309,307,1,0,0,0,309,308,1,0,0,0,310,55,1,0,0,0,311,315,5,6,0,0,312,
      313,5,12,0,0,313,316,5,8,0,0,314,316,3,26,13,0,315,312,1,0,0,0,315,
      314,1,0,0,0,316,317,1,0,0,0,317,318,3,42,21,0,318,57,1,0,0,0,319,323,
      5,6,0,0,320,322,8,6,0,0,321,320,1,0,0,0,322,325,1,0,0,0,323,321,1,
      0,0,0,323,324,1,0,0,0,324,59,1,0,0,0,325,323,1,0,0,0,326,328,8,6,0,
      0,327,326,1,0,0,0,328,329,1,0,0,0,329,327,1,0,0,0,329,330,1,0,0,0,
      330,61,1,0,0,0,48,65,69,74,81,84,89,91,109,116,122,126,134,142,146,
      150,155,159,163,167,169,175,179,184,187,192,216,222,224,227,232,236,
      240,244,248,252,256,258,264,272,277,279,293,300,305,309,315,323,329
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class TimedLineContext extends ParserRuleContext {
  WordLevelTimeLineContext? wordLevelTimeLine() => getRuleContext<WordLevelTimeLineContext>(0);
  LineLevelTimeLineContext? lineLevelTimeLine() => getRuleContext<LineLevelTimeLineContext>(0);
  EmptyContentTimeLineContext? emptyContentTimeLine() => getRuleContext<EmptyContentTimeLineContext>(0);
  TimedLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timedLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitTimedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class WordLevelTimeLineContext extends ParserRuleContext {
  TimeTagContext? timeTag() => getRuleContext<TimeTagContext>(0);
  List<SubtimeTagContext> subtimeTags() => getRuleContexts<SubtimeTagContext>();
  SubtimeTagContext? subtimeTag(int i) => getRuleContext<SubtimeTagContext>(i);
  List<TerminalNode> SPACEs() => getTokens(LRCEnhancedParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(LRCEnhancedParser.TOKEN_SPACE, i);
  List<RepeatedTimeTagContext> repeatedTimeTags() => getRuleContexts<RepeatedTimeTagContext>();
  RepeatedTimeTagContext? repeatedTimeTag(int i) => getRuleContext<RepeatedTimeTagContext>(i);
  List<LyricsContext> lyricss() => getRuleContexts<LyricsContext>();
  LyricsContext? lyrics(int i) => getRuleContext<LyricsContext>(i);
  WordLevelTimeLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_wordLevelTimeLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitWordLevelTimeLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class RepeatedTimeTagContext extends ParserRuleContext {
  TimeTagContext? timeTag() => getRuleContext<TimeTagContext>(0);
  RepeatedTimeTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_repeatedTimeTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitRepeatedTimeTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SubtimeTagContext extends ParserRuleContext {
  Token? min;
  Token? sec;
  Token? ms;
  TerminalNode? SUB_TIME_TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  TerminalNode? DOT() => getToken(LRCEnhancedParser.TOKEN_DOT, 0);
  TerminalNode? SUB_TIME_TAG_CLOSE() => getToken(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_CLOSE, 0);
  List<TerminalNode> DIGITs() => getTokens(LRCEnhancedParser.TOKEN_DIGIT);
  TerminalNode? DIGIT(int i) => getToken(LRCEnhancedParser.TOKEN_DIGIT, i);
  List<TerminalNode> TIME_NUMs() => getTokens(LRCEnhancedParser.TOKEN_TIME_NUM);
  TerminalNode? TIME_NUM(int i) => getToken(LRCEnhancedParser.TOKEN_TIME_NUM, i);
  SubtimeTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_subtimeTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitSubtimeTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? SUB_TIME_TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_OPEN, 0);
  TerminalNode? NEWLINE() => getToken(LRCEnhancedParser.TOKEN_NEWLINE, 0);
  AnnotationContext? annotation() => getRuleContext<AnnotationContext>(0);
  MissingWordCloseContext? missingWordClose() => getRuleContext<MissingWordCloseContext>(0);
  IncompleteWordTagContext? incompleteWordTag() => getRuleContext<IncompleteWordTagContext>(0);
  LyricsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyrics;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLyrics(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingWordCloseContext extends ParserRuleContext {
  TerminalNode? SUB_TIME_TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_OPEN, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  MissingWordCloseContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingWordClose;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitMissingWordClose(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteWordTagContext extends ParserRuleContext {
  List<TerminalNode> SUB_TIME_TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_OPEN);
  TerminalNode? SUB_TIME_TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_OPEN, i);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  List<TerminalNode> SUB_TIME_TAG_CLOSEs() => getTokens(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_CLOSE);
  TerminalNode? SUB_TIME_TAG_CLOSE(int i) => getToken(LRCEnhancedParser.TOKEN_SUB_TIME_TAG_CLOSE, i);
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  TerminalNode? TIME_NUM() => getToken(LRCEnhancedParser.TOKEN_TIME_NUM, 0);
  IncompleteWordTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteWordTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitIncompleteWordTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LrcFileContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(LRCEnhancedParser.TOKEN_EOF, 0);
  LrcFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lrcFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLrcFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdSectionContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<TerminalNode> SPACEs() => getTokens(LRCEnhancedParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(LRCEnhancedParser.TOKEN_SPACE, i);
  IdSectionContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idSection;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitIdSection(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimeSectionContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TimeSectionContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timeSection;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitTimeSection(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class EmptyContentTimeLineContext extends ParserRuleContext {
  TimeTagContext? timeTag() => getRuleContext<TimeTagContext>(0);
  TerminalNode? SPACE() => getToken(LRCEnhancedParser.TOKEN_SPACE, 0);
  EmptyContentTimeLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_emptyContentTimeLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitEmptyContentTimeLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineLevelTimeLineContext extends ParserRuleContext {
  List<TimeTagContext> timeTags() => getRuleContexts<TimeTagContext>();
  TimeTagContext? timeTag(int i) => getRuleContext<TimeTagContext>(i);
  Lyrics2Context? lyrics2() => getRuleContext<Lyrics2Context>(0);
  List<TerminalNode> SPACEs() => getTokens(LRCEnhancedParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(LRCEnhancedParser.TOKEN_SPACE, i);
  Lyrics1Context? lyrics1() => getRuleContext<Lyrics1Context>(0);
  LineLevelTimeLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lineLevelTimeLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLineLevelTimeLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimeTagContext extends ParserRuleContext {
  Token? min;
  Token? sec;
  Token? ms;
  TerminalNode? TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  TerminalNode? DOT() => getToken(LRCEnhancedParser.TOKEN_DOT, 0);
  TerminalNode? TAG_CLOSE() => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, 0);
  List<TerminalNode> DIGITs() => getTokens(LRCEnhancedParser.TOKEN_DIGIT);
  TerminalNode? DIGIT(int i) => getToken(LRCEnhancedParser.TOKEN_DIGIT, i);
  List<TerminalNode> TIME_NUMs() => getTokens(LRCEnhancedParser.TOKEN_TIME_NUM);
  TerminalNode? TIME_NUM(int i) => getToken(LRCEnhancedParser.TOKEN_TIME_NUM, i);
  TimeTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timeTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitTimeTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ClockFieldsContext extends ParserRuleContext {
  List<NumberContext> numbers() => getRuleContexts<NumberContext>();
  NumberContext? number(int i) => getRuleContext<NumberContext>(i);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  TerminalNode? DOT() => getToken(LRCEnhancedParser.TOKEN_DOT, 0);
  ClockFieldsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_clockFields;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitClockFields(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class Lyrics1Context extends ParserRuleContext {
  LineTextContext? lineText() => getRuleContext<LineTextContext>(0);
  Lyrics1Context([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyrics1;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLyrics1(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class Lyrics2Context extends ParserRuleContext {
  LineTextContext? lineText() => getRuleContext<LineTextContext>(0);
  Lyrics2Context([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyrics2;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLyrics2(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineTextContext extends ParserRuleContext {
  ExtraClosingBracketContext? extraClosingBracket() => getRuleContext<ExtraClosingBracketContext>(0);
  List<LyricsContext> lyricss() => getRuleContexts<LyricsContext>();
  LyricsContext? lyrics(int i) => getRuleContext<LyricsContext>(i);
  LineTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lineText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLineText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LinesContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  List<LineContext> lines() => getRuleContexts<LineContext>();
  LineContext? line(int i) => getRuleContext<LineContext>(i);
  LinesContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lines;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLines(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineContext extends ParserRuleContext {
  List<TerminalNode> SPACEs() => getTokens(LRCEnhancedParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(LRCEnhancedParser.TOKEN_SPACE, i);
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
    if (visitor is LRCEnhancedParserVisitor<T>) {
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
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitEntry(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdLineContext extends ParserRuleContext {
  Token? key;
  TerminalNode? TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, 0);
  TerminalNode? ID_KEY() => getToken(LRCEnhancedParser.TOKEN_ID_KEY, 0);
  ExtraClosingBracketContext? extraClosingBracket() => getRuleContext<ExtraClosingBracketContext>(0);
  IdLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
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
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCEnhancedParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  IdValueContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idValue;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitIdValue(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumericAnnotationContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, 0);
  NumericAnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_numericAnnotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitNumericAnnotation(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumberContext extends ParserRuleContext {
  TerminalNode? DIGIT() => getToken(LRCEnhancedParser.TOKEN_DIGIT, 0);
  TerminalNode? TIME_NUM() => getToken(LRCEnhancedParser.TOKEN_TIME_NUM, 0);
  NumberContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_number;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitNumber(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class AnnotationContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCEnhancedParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, i);
  TerminalNode? ID_KEY() => getToken(LRCEnhancedParser.TOKEN_ID_KEY, 0);
  TerminalNode? LYRICS_TEXT() => getToken(LRCEnhancedParser.TOKEN_LYRICS_TEXT, 0);
  List<TerminalNode> COLONs() => getTokens(LRCEnhancedParser.TOKEN_COLON);
  TerminalNode? COLON(int i) => getToken(LRCEnhancedParser.TOKEN_COLON, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  AnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_annotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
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
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitMergedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ExtraClosingBracketContext extends ParserRuleContext {
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCEnhancedParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, i);
  ExtraClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_extraClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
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
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitBrokenTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingClosingBracketContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? ID_KEY() => getToken(LRCEnhancedParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  MissingClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitMissingClosingBracket(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteTagContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  IncompleteTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitIncompleteTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class UnexpectedTextContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  UnexpectedTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_unexpectedText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitUnexpectedText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
