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
          RULE_incompleteTag = 29, RULE_unexpectedText = 30, RULE_document = 31,
          RULE_metadataDocument = 32, RULE_lyricsDocument = 33, RULE_skippedClock = 34,
          RULE_skippedId = 35;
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
    'unexpectedText', 'document', 'metadataDocument', 'lyricsDocument',
    'skippedClock', 'skippedId'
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
      state = 75;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 72;
        wordLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 73;
        lineLevelTimeLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 74;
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
      state = 77;
      timeTag();
      state = 84;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 79;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 78;
            match(TOKEN_SPACE);
          }

          state = 81;
          repeatedTimeTag();
        }
        state = 86;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      }
      state = 94;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 4, context)) {
      case 1:
        state = 87;
        match(TOKEN_SPACE);
        break;
      case 2:
        state = 91;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 3, context);
        while (_alt != 1 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1 + 1) {
            state = 88;
            lyrics();
          }
          state = 93;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 3, context);
        }
        break;
      }
      state = 96;
      subtimeTag();
      state = 101;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 99;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 5, context)) {
          case 1:
            state = 97;
            subtimeTag();
            break;
          case 2:
            state = 98;
            lyrics();
            break;
          }
        }
        state = 103;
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
      state = 104;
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
      state = 106;
      match(TOKEN_SUB_TIME_TAG_OPEN);
      state = 107;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 108;
      match(TOKEN_COLON);
      state = 109;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 110;
      match(TOKEN_DOT);
      state = 111;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 112;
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
      state = 119;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 7, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 114;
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
        state = 115;
        annotation();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 116;
        missingWordClose();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 117;
        incompleteWordTag();
        break;
      case 5:
        enterOuterAlt(_localctx, 5);
        state = 118;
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
      state = 121;
      match(TOKEN_SUB_TIME_TAG_OPEN);
      state = 122;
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
      state = 144;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 11, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 124;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 126;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
          state = 125;
          number();
        }

        state = 128;
        match(TOKEN_COLON);
        state = 132;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 129;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 86) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
          }
          state = 134;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
        }
        state = 136;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
        case 1:
          state = 135;
          match(TOKEN_SUB_TIME_TAG_CLOSE);
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 138;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 139;
        number();
        state = 140;
        match(TOKEN_SUB_TIME_TAG_CLOSE);
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 142;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 143;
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
      state = 146;
      lines();
      state = 147;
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
      state = 152;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 149;
        match(TOKEN_NEWLINE);
        state = 154;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 169;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 16, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 156;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 155;
            match(TOKEN_SPACE);
          }

          state = 158;
          idLine();
          state = 160;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 159;
            match(TOKEN_SPACE);
          }

          state = 163;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 162;
            match(TOKEN_NEWLINE);
            state = 165;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 171;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 16, context);
      }
      state = 179;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 173;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 172;
          match(TOKEN_SPACE);
        }

        state = 175;
        idLine();
        state = 177;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 176;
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
      state = 181;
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
      state = 183;
      timeTag();
      state = 185;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 20, context)) {
      case 1:
        state = 184;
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
      state = 202;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 24, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 187;
        timeTag();
        state = 192;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 189;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 188;
              match(TOKEN_SPACE);
            }

            state = 191;
            timeTag();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 194;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 22, context);
        } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
        state = 197;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 23, context)) {
        case 1:
          state = 196;
          lyrics2();
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 199;
        timeTag();
        state = 200;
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
      state = 204;
      match(TOKEN_TAG_OPEN);
      state = 205;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 206;
      match(TOKEN_COLON);
      state = 207;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 208;
      match(TOKEN_DOT);
      state = 209;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 210;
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
      state = 212;
      number();
      state = 213;
      match(TOKEN_COLON);
      state = 214;
      number();
      state = 215;
      match(TOKEN_DOT);
      state = 216;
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
      state = 218;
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
      state = 220;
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
      state = 234;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 222;
        extraClosingBracket();
        state = 226;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 223;
            lyrics();
          }
          state = 228;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 230;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 229;
            lyrics();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 232;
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
      state = 242;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 237;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16366) != 0)) {
            state = 236;
            line();
          }

          state = 239;
          match(TOKEN_NEWLINE);
        }
        state = 244;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
      }
      state = 246;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16366) != 0)) {
        state = 245;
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
      state = 268;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 36, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 248;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 250;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 31, context)) {
        case 1:
          state = 249;
          match(TOKEN_SPACE);
          break;
        }
        state = 252;
        entry();
        state = 262;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 254;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 253;
              match(TOKEN_SPACE);
            }

            state = 258;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 33, context)) {
            case 1:
              state = 256;
              mergedLine();
              break;
            case 2:
              state = 257;
              brokenTag();
              break;
            }
          }
          state = 264;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
        }
        state = 266;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 265;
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
      state = 274;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 37, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 270;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 271;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 272;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 273;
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
    try {
      enterOuterAlt(_localctx, 1);
      state = 276;
      match(TOKEN_TAG_OPEN);
      state = 277;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 278;
      match(TOKEN_COLON);
      state = 279;
      idValue();
      state = 280;
      match(TOKEN_TAG_CLOSE);
      state = 282;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 38, context)) {
      case 1:
        state = 281;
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
    enterRule(_localctx, 42, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 289;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 40, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 287;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 39, context)) {
          case 1:
            state = 284;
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
            state = 285;
            annotation();
            break;
          case 3:
            state = 286;
            numericAnnotation();
            break;
          }
        }
        state = 291;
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
      state = 292;
      match(TOKEN_TAG_OPEN);
      state = 293;
      number();
      state = 294;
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
      state = 296;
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
      state = 298;
      match(TOKEN_TAG_OPEN);
      state = 299;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 303;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 15918) != 0)) {
        state = 300;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 464) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 305;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 306;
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
      state = 310;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 42, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 308;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 309;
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
      state = 313;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 312;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 315;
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
      state = 319;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 44, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 317;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 318;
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
      state = 321;
      match(TOKEN_TAG_OPEN);
      state = 325;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 322;
        match(TOKEN_ID_KEY);
        state = 323;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 324;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 327;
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
      state = 329;
      match(TOKEN_TAG_OPEN);
      state = 333;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 46, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 330;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 335;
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
      state = 337;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 336;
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
        state = 339;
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

  DocumentContext document() {
    dynamic _localctx = DocumentContext(context, state);
    enterRule(_localctx, 62, RULE_document);
    try {
      enterOuterAlt(_localctx, 1);
      state = 341;
      lines();
      state = 342;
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
    enterRule(_localctx, 64, RULE_metadataDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 350;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16382) != 0)) {
        state = 348;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 48, context)) {
        case 1:
          state = 344;
          idLine();
          break;
        case 2:
          state = 345;
          skippedClock();
          break;
        case 3:
          state = 346;
          brokenTag();
          break;
        case 4:
          state = 347;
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
        state = 352;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 353;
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
    enterRule(_localctx, 66, RULE_lyricsDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 361;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16382) != 0)) {
        state = 359;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 50, context)) {
        case 1:
          state = 355;
          timedLine();
          break;
        case 2:
          state = 356;
          skippedId();
          break;
        case 3:
          state = 357;
          brokenTag();
          break;
        case 4:
          state = 358;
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
        state = 363;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 364;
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
    enterRule(_localctx, 68, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 366;
      match(TOKEN_TAG_OPEN);
      state = 367;
      number();
      state = 371;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 52, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 368;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 373;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 52, context);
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
    enterRule(_localctx, 70, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 374;
      match(TOKEN_TAG_OPEN);
      state = 375;
      match(TOKEN_ID_KEY);
      state = 376;
      match(TOKEN_COLON);
      state = 382;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 54, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 380;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 53, context)) {
          case 1:
            state = 377;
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
            state = 378;
            annotation();
            break;
          case 3:
            state = 379;
            numericAnnotation();
            break;
          }
        }
        state = 384;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 54, context);
      }
      state = 388;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 55, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 385;
          match(TOKEN_TAG_CLOSE);
        }
        state = 390;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 55, context);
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
      4,1,13,392,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,2,30,7,30,2,31,7,31,2,32,7,32,2,33,7,33,2,34,
      7,34,2,35,7,35,1,0,1,0,1,0,3,0,76,8,0,1,1,1,1,3,1,80,8,1,1,1,5,1,83,
      8,1,10,1,12,1,86,9,1,1,1,1,1,5,1,90,8,1,10,1,12,1,93,9,1,3,1,95,8,
      1,1,1,1,1,1,1,5,1,100,8,1,10,1,12,1,103,9,1,1,2,1,2,1,3,1,3,1,3,1,
      3,1,3,1,3,1,3,1,3,1,4,1,4,1,4,1,4,1,4,3,4,120,8,4,1,5,1,5,1,5,1,6,
      1,6,3,6,127,8,6,1,6,1,6,5,6,131,8,6,10,6,12,6,134,9,6,1,6,3,6,137,
      8,6,1,6,1,6,1,6,1,6,1,6,1,6,3,6,145,8,6,1,7,1,7,1,7,1,8,5,8,151,8,
      8,10,8,12,8,154,9,8,1,8,3,8,157,8,8,1,8,1,8,3,8,161,8,8,1,8,4,8,164,
      8,8,11,8,12,8,165,5,8,168,8,8,10,8,12,8,171,9,8,1,8,3,8,174,8,8,1,
      8,1,8,3,8,178,8,8,3,8,180,8,8,1,9,1,9,1,10,1,10,3,10,186,8,10,1,11,
      1,11,3,11,190,8,11,1,11,4,11,193,8,11,11,11,12,11,194,1,11,3,11,198,
      8,11,1,11,1,11,1,11,3,11,203,8,11,1,12,1,12,1,12,1,12,1,12,1,12,1,
      12,1,12,1,13,1,13,1,13,1,13,1,13,1,13,1,14,1,14,1,15,1,15,1,16,1,16,
      5,16,225,8,16,10,16,12,16,228,9,16,1,16,4,16,231,8,16,11,16,12,16,
      232,3,16,235,8,16,1,17,3,17,238,8,17,1,17,5,17,241,8,17,10,17,12,17,
      244,9,17,1,17,3,17,247,8,17,1,18,1,18,3,18,251,8,18,1,18,1,18,3,18,
      255,8,18,1,18,1,18,3,18,259,8,18,5,18,261,8,18,10,18,12,18,264,9,18,
      1,18,3,18,267,8,18,3,18,269,8,18,1,19,1,19,1,19,1,19,3,19,275,8,19,
      1,20,1,20,1,20,1,20,1,20,1,20,3,20,283,8,20,1,21,1,21,1,21,5,21,288,
      8,21,10,21,12,21,291,9,21,1,22,1,22,1,22,1,22,1,23,1,23,1,24,1,24,
      1,24,5,24,302,8,24,10,24,12,24,305,9,24,1,24,1,24,1,25,1,25,3,25,311,
      8,25,1,26,4,26,314,8,26,11,26,12,26,315,1,27,1,27,3,27,320,8,27,1,
      28,1,28,1,28,1,28,3,28,326,8,28,1,28,1,28,1,29,1,29,5,29,332,8,29,
      10,29,12,29,335,9,29,1,30,4,30,338,8,30,11,30,12,30,339,1,31,1,31,
      1,31,1,32,1,32,1,32,1,32,5,32,349,8,32,10,32,12,32,352,9,32,1,32,1,
      32,1,33,1,33,1,33,1,33,5,33,360,8,33,10,33,12,33,363,9,33,1,33,1,33,
      1,34,1,34,1,34,5,34,370,8,34,10,34,12,34,373,9,34,1,35,1,35,1,35,1,
      35,1,35,1,35,5,35,381,8,35,10,35,12,35,384,9,35,1,35,5,35,387,8,35,
      10,35,12,35,390,9,35,1,35,1,91,0,36,0,2,4,6,8,10,12,14,16,18,20,22,
      24,26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64,66,
      68,70,0,8,1,0,10,11,3,0,1,1,4,4,6,6,3,0,1,2,4,4,6,6,2,0,4,4,6,7,1,
      0,12,13,2,0,4,4,6,8,2,0,4,4,6,6,1,0,6,6,424,0,75,1,0,0,0,2,77,1,0,
      0,0,4,104,1,0,0,0,6,106,1,0,0,0,8,119,1,0,0,0,10,121,1,0,0,0,12,144,
      1,0,0,0,14,146,1,0,0,0,16,152,1,0,0,0,18,181,1,0,0,0,20,183,1,0,0,
      0,22,202,1,0,0,0,24,204,1,0,0,0,26,212,1,0,0,0,28,218,1,0,0,0,30,220,
      1,0,0,0,32,234,1,0,0,0,34,242,1,0,0,0,36,268,1,0,0,0,38,274,1,0,0,
      0,40,276,1,0,0,0,42,289,1,0,0,0,44,292,1,0,0,0,46,296,1,0,0,0,48,298,
      1,0,0,0,50,310,1,0,0,0,52,313,1,0,0,0,54,319,1,0,0,0,56,321,1,0,0,
      0,58,329,1,0,0,0,60,337,1,0,0,0,62,341,1,0,0,0,64,350,1,0,0,0,66,361,
      1,0,0,0,68,366,1,0,0,0,70,374,1,0,0,0,72,76,3,2,1,0,73,76,3,22,11,
      0,74,76,3,20,10,0,75,72,1,0,0,0,75,73,1,0,0,0,75,74,1,0,0,0,76,1,1,
      0,0,0,77,84,3,24,12,0,78,80,5,5,0,0,79,78,1,0,0,0,79,80,1,0,0,0,80,
      81,1,0,0,0,81,83,3,4,2,0,82,79,1,0,0,0,83,86,1,0,0,0,84,82,1,0,0,0,
      84,85,1,0,0,0,85,94,1,0,0,0,86,84,1,0,0,0,87,95,5,5,0,0,88,90,3,8,
      4,0,89,88,1,0,0,0,90,93,1,0,0,0,91,92,1,0,0,0,91,89,1,0,0,0,92,95,
      1,0,0,0,93,91,1,0,0,0,94,87,1,0,0,0,94,91,1,0,0,0,95,96,1,0,0,0,96,
      101,3,6,3,0,97,100,3,6,3,0,98,100,3,8,4,0,99,97,1,0,0,0,99,98,1,0,
      0,0,100,103,1,0,0,0,101,99,1,0,0,0,101,102,1,0,0,0,102,3,1,0,0,0,103,
      101,1,0,0,0,104,105,3,24,12,0,105,5,1,0,0,0,106,107,5,1,0,0,107,108,
      7,0,0,0,108,109,5,8,0,0,109,110,7,0,0,0,110,111,5,9,0,0,111,112,7,
      0,0,0,112,113,5,2,0,0,113,7,1,0,0,0,114,120,8,1,0,0,115,120,3,48,24,
      0,116,120,3,10,5,0,117,120,3,12,6,0,118,120,5,1,0,0,119,114,1,0,0,
      0,119,115,1,0,0,0,119,116,1,0,0,0,119,117,1,0,0,0,119,118,1,0,0,0,
      120,9,1,0,0,0,121,122,5,1,0,0,122,123,3,26,13,0,123,11,1,0,0,0,124,
      126,5,1,0,0,125,127,3,46,23,0,126,125,1,0,0,0,126,127,1,0,0,0,127,
      128,1,0,0,0,128,132,5,8,0,0,129,131,8,2,0,0,130,129,1,0,0,0,131,134,
      1,0,0,0,132,130,1,0,0,0,132,133,1,0,0,0,133,136,1,0,0,0,134,132,1,
      0,0,0,135,137,5,2,0,0,136,135,1,0,0,0,136,137,1,0,0,0,137,145,1,0,
      0,0,138,139,5,1,0,0,139,140,3,46,23,0,140,141,5,2,0,0,141,145,1,0,
      0,0,142,143,5,1,0,0,143,145,5,11,0,0,144,124,1,0,0,0,144,138,1,0,0,
      0,144,142,1,0,0,0,145,13,1,0,0,0,146,147,3,34,17,0,147,148,5,0,0,1,
      148,15,1,0,0,0,149,151,5,4,0,0,150,149,1,0,0,0,151,154,1,0,0,0,152,
      150,1,0,0,0,152,153,1,0,0,0,153,169,1,0,0,0,154,152,1,0,0,0,155,157,
      5,5,0,0,156,155,1,0,0,0,156,157,1,0,0,0,157,158,1,0,0,0,158,160,3,
      40,20,0,159,161,5,5,0,0,160,159,1,0,0,0,160,161,1,0,0,0,161,163,1,
      0,0,0,162,164,5,4,0,0,163,162,1,0,0,0,164,165,1,0,0,0,165,163,1,0,
      0,0,165,166,1,0,0,0,166,168,1,0,0,0,167,156,1,0,0,0,168,171,1,0,0,
      0,169,167,1,0,0,0,169,170,1,0,0,0,170,179,1,0,0,0,171,169,1,0,0,0,
      172,174,5,5,0,0,173,172,1,0,0,0,173,174,1,0,0,0,174,175,1,0,0,0,175,
      177,3,40,20,0,176,178,5,5,0,0,177,176,1,0,0,0,177,178,1,0,0,0,178,
      180,1,0,0,0,179,173,1,0,0,0,179,180,1,0,0,0,180,17,1,0,0,0,181,182,
      3,34,17,0,182,19,1,0,0,0,183,185,3,24,12,0,184,186,5,5,0,0,185,184,
      1,0,0,0,185,186,1,0,0,0,186,21,1,0,0,0,187,192,3,24,12,0,188,190,5,
      5,0,0,189,188,1,0,0,0,189,190,1,0,0,0,190,191,1,0,0,0,191,193,3,24,
      12,0,192,189,1,0,0,0,193,194,1,0,0,0,194,192,1,0,0,0,194,195,1,0,0,
      0,195,197,1,0,0,0,196,198,3,30,15,0,197,196,1,0,0,0,197,198,1,0,0,
      0,198,203,1,0,0,0,199,200,3,24,12,0,200,201,3,28,14,0,201,203,1,0,
      0,0,202,187,1,0,0,0,202,199,1,0,0,0,203,23,1,0,0,0,204,205,5,6,0,0,
      205,206,7,0,0,0,206,207,5,8,0,0,207,208,7,0,0,0,208,209,5,9,0,0,209,
      210,7,0,0,0,210,211,5,7,0,0,211,25,1,0,0,0,212,213,3,46,23,0,213,214,
      5,8,0,0,214,215,3,46,23,0,215,216,5,9,0,0,216,217,3,46,23,0,217,27,
      1,0,0,0,218,219,3,32,16,0,219,29,1,0,0,0,220,221,3,32,16,0,221,31,
      1,0,0,0,222,226,3,52,26,0,223,225,3,8,4,0,224,223,1,0,0,0,225,228,
      1,0,0,0,226,224,1,0,0,0,226,227,1,0,0,0,227,235,1,0,0,0,228,226,1,
      0,0,0,229,231,3,8,4,0,230,229,1,0,0,0,231,232,1,0,0,0,232,230,1,0,
      0,0,232,233,1,0,0,0,233,235,1,0,0,0,234,222,1,0,0,0,234,230,1,0,0,
      0,235,33,1,0,0,0,236,238,3,36,18,0,237,236,1,0,0,0,237,238,1,0,0,0,
      238,239,1,0,0,0,239,241,5,4,0,0,240,237,1,0,0,0,241,244,1,0,0,0,242,
      240,1,0,0,0,242,243,1,0,0,0,243,246,1,0,0,0,244,242,1,0,0,0,245,247,
      3,36,18,0,246,245,1,0,0,0,246,247,1,0,0,0,247,35,1,0,0,0,248,269,5,
      5,0,0,249,251,5,5,0,0,250,249,1,0,0,0,250,251,1,0,0,0,251,252,1,0,
      0,0,252,262,3,38,19,0,253,255,5,5,0,0,254,253,1,0,0,0,254,255,1,0,
      0,0,255,258,1,0,0,0,256,259,3,50,25,0,257,259,3,54,27,0,258,256,1,
      0,0,0,258,257,1,0,0,0,259,261,1,0,0,0,260,254,1,0,0,0,261,264,1,0,
      0,0,262,260,1,0,0,0,262,263,1,0,0,0,263,266,1,0,0,0,264,262,1,0,0,
      0,265,267,5,5,0,0,266,265,1,0,0,0,266,267,1,0,0,0,267,269,1,0,0,0,
      268,248,1,0,0,0,268,250,1,0,0,0,269,37,1,0,0,0,270,275,3,40,20,0,271,
      275,3,0,0,0,272,275,3,54,27,0,273,275,3,60,30,0,274,270,1,0,0,0,274,
      271,1,0,0,0,274,272,1,0,0,0,274,273,1,0,0,0,275,39,1,0,0,0,276,277,
      5,6,0,0,277,278,5,12,0,0,278,279,5,8,0,0,279,280,3,42,21,0,280,282,
      5,7,0,0,281,283,3,52,26,0,282,281,1,0,0,0,282,283,1,0,0,0,283,41,1,
      0,0,0,284,288,8,3,0,0,285,288,3,48,24,0,286,288,3,44,22,0,287,284,
      1,0,0,0,287,285,1,0,0,0,287,286,1,0,0,0,288,291,1,0,0,0,289,287,1,
      0,0,0,289,290,1,0,0,0,290,43,1,0,0,0,291,289,1,0,0,0,292,293,5,6,0,
      0,293,294,3,46,23,0,294,295,5,7,0,0,295,45,1,0,0,0,296,297,7,0,0,0,
      297,47,1,0,0,0,298,299,5,6,0,0,299,303,7,4,0,0,300,302,8,5,0,0,301,
      300,1,0,0,0,302,305,1,0,0,0,303,301,1,0,0,0,303,304,1,0,0,0,304,306,
      1,0,0,0,305,303,1,0,0,0,306,307,5,7,0,0,307,49,1,0,0,0,308,311,3,40,
      20,0,309,311,3,0,0,0,310,308,1,0,0,0,310,309,1,0,0,0,311,51,1,0,0,
      0,312,314,5,7,0,0,313,312,1,0,0,0,314,315,1,0,0,0,315,313,1,0,0,0,
      315,316,1,0,0,0,316,53,1,0,0,0,317,320,3,56,28,0,318,320,3,58,29,0,
      319,317,1,0,0,0,319,318,1,0,0,0,320,55,1,0,0,0,321,325,5,6,0,0,322,
      323,5,12,0,0,323,326,5,8,0,0,324,326,3,26,13,0,325,322,1,0,0,0,325,
      324,1,0,0,0,326,327,1,0,0,0,327,328,3,42,21,0,328,57,1,0,0,0,329,333,
      5,6,0,0,330,332,8,6,0,0,331,330,1,0,0,0,332,335,1,0,0,0,333,331,1,
      0,0,0,333,334,1,0,0,0,334,59,1,0,0,0,335,333,1,0,0,0,336,338,8,6,0,
      0,337,336,1,0,0,0,338,339,1,0,0,0,339,337,1,0,0,0,339,340,1,0,0,0,
      340,61,1,0,0,0,341,342,3,34,17,0,342,343,5,0,0,1,343,63,1,0,0,0,344,
      349,3,40,20,0,345,349,3,68,34,0,346,349,3,54,27,0,347,349,8,7,0,0,
      348,344,1,0,0,0,348,345,1,0,0,0,348,346,1,0,0,0,348,347,1,0,0,0,349,
      352,1,0,0,0,350,348,1,0,0,0,350,351,1,0,0,0,351,353,1,0,0,0,352,350,
      1,0,0,0,353,354,5,0,0,1,354,65,1,0,0,0,355,360,3,0,0,0,356,360,3,70,
      35,0,357,360,3,54,27,0,358,360,8,7,0,0,359,355,1,0,0,0,359,356,1,0,
      0,0,359,357,1,0,0,0,359,358,1,0,0,0,360,363,1,0,0,0,361,359,1,0,0,
      0,361,362,1,0,0,0,362,364,1,0,0,0,363,361,1,0,0,0,364,365,5,0,0,1,
      365,67,1,0,0,0,366,367,5,6,0,0,367,371,3,46,23,0,368,370,8,6,0,0,369,
      368,1,0,0,0,370,373,1,0,0,0,371,369,1,0,0,0,371,372,1,0,0,0,372,69,
      1,0,0,0,373,371,1,0,0,0,374,375,5,6,0,0,375,376,5,12,0,0,376,382,5,
      8,0,0,377,381,8,3,0,0,378,381,3,48,24,0,379,381,3,44,22,0,380,377,
      1,0,0,0,380,378,1,0,0,0,380,379,1,0,0,0,381,384,1,0,0,0,382,380,1,
      0,0,0,382,383,1,0,0,0,383,388,1,0,0,0,384,382,1,0,0,0,385,387,5,7,
      0,0,386,385,1,0,0,0,387,390,1,0,0,0,388,386,1,0,0,0,388,389,1,0,0,
      0,389,71,1,0,0,0,390,388,1,0,0,0,56,75,79,84,91,94,99,101,119,126,
      132,136,144,152,156,160,165,169,173,177,179,185,189,194,197,202,226,
      232,234,237,242,246,250,254,258,262,266,268,274,282,287,289,303,310,
      315,319,325,333,339,348,350,359,361,371,380,382,388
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

class DocumentContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(LRCEnhancedParser.TOKEN_EOF, 0);
  DocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_document;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MetadataDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(LRCEnhancedParser.TOKEN_EOF, 0);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<SkippedClockContext> skippedClocks() => getRuleContexts<SkippedClockContext>();
  SkippedClockContext? skippedClock(int i) => getRuleContext<SkippedClockContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  MetadataDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitMetadataDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(LRCEnhancedParser.TOKEN_EOF, 0);
  List<TimedLineContext> timedLines() => getRuleContexts<TimedLineContext>();
  TimedLineContext? timedLine(int i) => getRuleContext<TimedLineContext>(i);
  List<SkippedIdContext> skippedIds() => getRuleContexts<SkippedIdContext>();
  SkippedIdContext? skippedId(int i) => getRuleContext<SkippedIdContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  LyricsDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyricsDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitLyricsDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedClockContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  SkippedClockContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedClock;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitSkippedClock(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedIdContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCEnhancedParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, i);
  TerminalNode? ID_KEY() => getToken(LRCEnhancedParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  List<AnnotationContext> annotations() => getRuleContexts<AnnotationContext>();
  AnnotationContext? annotation(int i) => getRuleContext<AnnotationContext>(i);
  List<NumericAnnotationContext> numericAnnotations() => getRuleContexts<NumericAnnotationContext>();
  NumericAnnotationContext? numericAnnotation(int i) => getRuleContext<NumericAnnotationContext>(i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCEnhancedParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCEnhancedParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCEnhancedParser.TOKEN_NEWLINE, i);
  SkippedIdContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedId;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitSkippedId(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
