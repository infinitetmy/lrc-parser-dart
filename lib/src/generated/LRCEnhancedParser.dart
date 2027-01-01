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
          RULE_number = 23, RULE_metadataKey = 24, RULE_annotation = 25,
          RULE_mergedLine = 26, RULE_extraClosingBracket = 27, RULE_brokenTag = 28,
          RULE_missingClosingBracket = 29, RULE_incompleteTag = 30, RULE_unexpectedText = 31,
          RULE_document = 32, RULE_metadataDocument = 33, RULE_lyricsDocument = 34,
          RULE_skippedClock = 35, RULE_skippedId = 36;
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
    'idValue', 'numericAnnotation', 'number', 'metadataKey', 'annotation',
    'mergedLine', 'extraClosingBracket', 'brokenTag', 'missingClosingBracket',
    'incompleteTag', 'unexpectedText', 'document', 'metadataDocument', 'lyricsDocument',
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
      state = 77;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 0, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 74;
        wordLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 75;
        lineLevelTimeLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 76;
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
      state = 79;
      timeTag();
      state = 86;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 81;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 80;
            match(TOKEN_SPACE);
          }

          state = 83;
          repeatedTimeTag();
        }
        state = 88;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 2, context);
      }
      state = 96;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 4, context)) {
      case 1:
        state = 89;
        match(TOKEN_SPACE);
        break;
      case 2:
        state = 93;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 3, context);
        while (_alt != 1 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1 + 1) {
            state = 90;
            lyrics();
          }
          state = 95;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 3, context);
        }
        break;
      }
      state = 98;
      subtimeTag();
      state = 103;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 6, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 101;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 5, context)) {
          case 1:
            state = 99;
            subtimeTag();
            break;
          case 2:
            state = 100;
            lyrics();
            break;
          }
        }
        state = 105;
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
      state = 106;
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
      state = 108;
      match(TOKEN_SUB_TIME_TAG_OPEN);
      state = 109;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 110;
      match(TOKEN_COLON);
      state = 111;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 112;
      match(TOKEN_DOT);
      state = 113;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 114;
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
      state = 121;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 7, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 116;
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
        state = 117;
        annotation();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 118;
        missingWordClose();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 119;
        incompleteWordTag();
        break;
      case 5:
        enterOuterAlt(_localctx, 5);
        state = 120;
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
      state = 123;
      match(TOKEN_SUB_TIME_TAG_OPEN);
      state = 124;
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
      state = 146;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 11, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 126;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 128;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
          state = 127;
          number();
        }

        state = 130;
        match(TOKEN_COLON);
        state = 134;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 131;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 86) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
          }
          state = 136;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
        }
        state = 138;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
        case 1:
          state = 137;
          match(TOKEN_SUB_TIME_TAG_CLOSE);
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 140;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 141;
        number();
        state = 142;
        match(TOKEN_SUB_TIME_TAG_CLOSE);
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 144;
        match(TOKEN_SUB_TIME_TAG_OPEN);
        state = 145;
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
      state = 148;
      lines();
      state = 149;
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
      state = 154;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 151;
        match(TOKEN_NEWLINE);
        state = 156;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 171;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 16, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 158;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 157;
            match(TOKEN_SPACE);
          }

          state = 160;
          idLine();
          state = 162;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 161;
            match(TOKEN_SPACE);
          }

          state = 165;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 164;
            match(TOKEN_NEWLINE);
            state = 167;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 173;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 16, context);
      }
      state = 181;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 175;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 174;
          match(TOKEN_SPACE);
        }

        state = 177;
        idLine();
        state = 179;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 178;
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
      state = 183;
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
      state = 185;
      timeTag();
      state = 187;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 20, context)) {
      case 1:
        state = 186;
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
      state = 204;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 24, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 189;
        timeTag();
        state = 194;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 191;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 190;
              match(TOKEN_SPACE);
            }

            state = 193;
            timeTag();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 196;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 22, context);
        } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
        state = 199;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 23, context)) {
        case 1:
          state = 198;
          lyrics2();
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 201;
        timeTag();
        state = 202;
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
      state = 206;
      match(TOKEN_TAG_OPEN);
      state = 207;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 208;
      match(TOKEN_COLON);
      state = 209;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 210;
      match(TOKEN_DOT);
      state = 211;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 212;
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
      state = 214;
      number();
      state = 215;
      match(TOKEN_COLON);
      state = 216;
      number();
      state = 217;
      match(TOKEN_DOT);
      state = 218;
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

  Lyrics2Context lyrics2() {
    dynamic _localctx = Lyrics2Context(context, state);
    enterRule(_localctx, 30, RULE_lyrics2);
    try {
      enterOuterAlt(_localctx, 1);
      state = 222;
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
      state = 236;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 224;
        extraClosingBracket();
        state = 228;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 225;
            lyrics();
          }
          state = 230;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 232;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 231;
            lyrics();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 234;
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
      state = 244;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 239;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16366) != 0)) {
            state = 238;
            line();
          }

          state = 241;
          match(TOKEN_NEWLINE);
        }
        state = 246;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 29, context);
      }
      state = 248;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16366) != 0)) {
        state = 247;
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
      state = 270;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 36, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 250;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 252;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 31, context)) {
        case 1:
          state = 251;
          match(TOKEN_SPACE);
          break;
        }
        state = 254;
        entry();
        state = 264;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 256;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 255;
              match(TOKEN_SPACE);
            }

            state = 260;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 33, context)) {
            case 1:
              state = 258;
              mergedLine();
              break;
            case 2:
              state = 259;
              brokenTag();
              break;
            }
          }
          state = 266;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
        }
        state = 268;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 267;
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
      state = 276;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 37, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 272;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 273;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 274;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 275;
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
      state = 278;
      match(TOKEN_TAG_OPEN);
      state = 279;
      _localctx.key = metadataKey();
      state = 280;
      match(TOKEN_COLON);
      state = 281;
      idValue();
      state = 282;
      match(TOKEN_TAG_CLOSE);
      state = 284;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 38, context)) {
      case 1:
        state = 283;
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
      state = 291;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 40, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 289;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 39, context)) {
          case 1:
            state = 286;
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
            state = 287;
            annotation();
            break;
          case 3:
            state = 288;
            numericAnnotation();
            break;
          }
        }
        state = 293;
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
      state = 294;
      match(TOKEN_TAG_OPEN);
      state = 295;
      number();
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

  NumberContext number() {
    dynamic _localctx = NumberContext(context, state);
    enterRule(_localctx, 46, RULE_number);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 298;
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
    enterRule(_localctx, 48, RULE_metadataKey);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 301;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
        state = 300;
        number();
      }

      state = 303;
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
    enterRule(_localctx, 50, RULE_annotation);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 305;
      match(TOKEN_TAG_OPEN);
      state = 306;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 310;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 15918) != 0)) {
        state = 307;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 464) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 312;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 313;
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
    enterRule(_localctx, 52, RULE_mergedLine);
    try {
      state = 317;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 43, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 315;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 316;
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
    enterRule(_localctx, 54, RULE_extraClosingBracket);
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 320;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 319;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 322;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 44, context);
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
    enterRule(_localctx, 56, RULE_brokenTag);
    try {
      state = 326;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 45, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 324;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 325;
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
    enterRule(_localctx, 58, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 328;
      match(TOKEN_TAG_OPEN);
      state = 333;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 46, context)) {
      case 1:
        state = 329;
        metadataKey();
        state = 330;
        match(TOKEN_COLON);
        break;
      case 2:
        state = 332;
        clockFields();
        break;
      }
      state = 335;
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
    enterRule(_localctx, 60, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 337;
      match(TOKEN_TAG_OPEN);
      state = 341;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 47, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 338;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 343;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 47, context);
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
    enterRule(_localctx, 62, RULE_unexpectedText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 345;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 344;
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
        state = 347;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 48, context);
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
    enterRule(_localctx, 64, RULE_document);
    try {
      enterOuterAlt(_localctx, 1);
      state = 349;
      lines();
      state = 350;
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
    enterRule(_localctx, 66, RULE_metadataDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 358;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16382) != 0)) {
        state = 356;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 49, context)) {
        case 1:
          state = 352;
          idLine();
          break;
        case 2:
          state = 353;
          skippedClock();
          break;
        case 3:
          state = 354;
          brokenTag();
          break;
        case 4:
          state = 355;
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
        state = 360;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 361;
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
    enterRule(_localctx, 68, RULE_lyricsDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 369;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 16382) != 0)) {
        state = 367;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 51, context)) {
        case 1:
          state = 363;
          timedLine();
          break;
        case 2:
          state = 364;
          skippedId();
          break;
        case 3:
          state = 365;
          brokenTag();
          break;
        case 4:
          state = 366;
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
        state = 371;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 372;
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
    enterRule(_localctx, 70, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 374;
      match(TOKEN_TAG_OPEN);
      state = 375;
      number();
      state = 379;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 53, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 376;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 381;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 53, context);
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
    enterRule(_localctx, 72, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 382;
      match(TOKEN_TAG_OPEN);
      state = 383;
      metadataKey();
      state = 384;
      match(TOKEN_COLON);
      state = 390;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 55, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 388;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 54, context)) {
          case 1:
            state = 385;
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
            state = 386;
            annotation();
            break;
          case 3:
            state = 387;
            numericAnnotation();
            break;
          }
        }
        state = 392;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 55, context);
      }
      state = 396;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 56, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 393;
          match(TOKEN_TAG_CLOSE);
        }
        state = 398;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 56, context);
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
      4,1,13,400,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,2,30,7,30,2,31,7,31,2,32,7,32,2,33,7,33,2,34,
      7,34,2,35,7,35,2,36,7,36,1,0,1,0,1,0,3,0,78,8,0,1,1,1,1,3,1,82,8,1,
      1,1,5,1,85,8,1,10,1,12,1,88,9,1,1,1,1,1,5,1,92,8,1,10,1,12,1,95,9,
      1,3,1,97,8,1,1,1,1,1,1,1,5,1,102,8,1,10,1,12,1,105,9,1,1,2,1,2,1,3,
      1,3,1,3,1,3,1,3,1,3,1,3,1,3,1,4,1,4,1,4,1,4,1,4,3,4,122,8,4,1,5,1,
      5,1,5,1,6,1,6,3,6,129,8,6,1,6,1,6,5,6,133,8,6,10,6,12,6,136,9,6,1,
      6,3,6,139,8,6,1,6,1,6,1,6,1,6,1,6,1,6,3,6,147,8,6,1,7,1,7,1,7,1,8,
      5,8,153,8,8,10,8,12,8,156,9,8,1,8,3,8,159,8,8,1,8,1,8,3,8,163,8,8,
      1,8,4,8,166,8,8,11,8,12,8,167,5,8,170,8,8,10,8,12,8,173,9,8,1,8,3,
      8,176,8,8,1,8,1,8,3,8,180,8,8,3,8,182,8,8,1,9,1,9,1,10,1,10,3,10,188,
      8,10,1,11,1,11,3,11,192,8,11,1,11,4,11,195,8,11,11,11,12,11,196,1,
      11,3,11,200,8,11,1,11,1,11,1,11,3,11,205,8,11,1,12,1,12,1,12,1,12,
      1,12,1,12,1,12,1,12,1,13,1,13,1,13,1,13,1,13,1,13,1,14,1,14,1,15,1,
      15,1,16,1,16,5,16,227,8,16,10,16,12,16,230,9,16,1,16,4,16,233,8,16,
      11,16,12,16,234,3,16,237,8,16,1,17,3,17,240,8,17,1,17,5,17,243,8,17,
      10,17,12,17,246,9,17,1,17,3,17,249,8,17,1,18,1,18,3,18,253,8,18,1,
      18,1,18,3,18,257,8,18,1,18,1,18,3,18,261,8,18,5,18,263,8,18,10,18,
      12,18,266,9,18,1,18,3,18,269,8,18,3,18,271,8,18,1,19,1,19,1,19,1,19,
      3,19,277,8,19,1,20,1,20,1,20,1,20,1,20,1,20,3,20,285,8,20,1,21,1,21,
      1,21,5,21,290,8,21,10,21,12,21,293,9,21,1,22,1,22,1,22,1,22,1,23,1,
      23,1,24,3,24,302,8,24,1,24,1,24,1,25,1,25,1,25,5,25,309,8,25,10,25,
      12,25,312,9,25,1,25,1,25,1,26,1,26,3,26,318,8,26,1,27,4,27,321,8,27,
      11,27,12,27,322,1,28,1,28,3,28,327,8,28,1,29,1,29,1,29,1,29,1,29,3,
      29,334,8,29,1,29,1,29,1,30,1,30,5,30,340,8,30,10,30,12,30,343,9,30,
      1,31,4,31,346,8,31,11,31,12,31,347,1,32,1,32,1,32,1,33,1,33,1,33,1,
      33,5,33,357,8,33,10,33,12,33,360,9,33,1,33,1,33,1,34,1,34,1,34,1,34,
      5,34,368,8,34,10,34,12,34,371,9,34,1,34,1,34,1,35,1,35,1,35,5,35,378,
      8,35,10,35,12,35,381,9,35,1,36,1,36,1,36,1,36,1,36,1,36,5,36,389,8,
      36,10,36,12,36,392,9,36,1,36,5,36,395,8,36,10,36,12,36,398,9,36,1,
      36,1,93,0,37,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,
      40,42,44,46,48,50,52,54,56,58,60,62,64,66,68,70,72,0,8,1,0,10,11,3,
      0,1,1,4,4,6,6,3,0,1,2,4,4,6,6,2,0,4,4,6,7,1,0,12,13,2,0,4,4,6,8,2,
      0,4,4,6,6,1,0,6,6,432,0,77,1,0,0,0,2,79,1,0,0,0,4,106,1,0,0,0,6,108,
      1,0,0,0,8,121,1,0,0,0,10,123,1,0,0,0,12,146,1,0,0,0,14,148,1,0,0,0,
      16,154,1,0,0,0,18,183,1,0,0,0,20,185,1,0,0,0,22,204,1,0,0,0,24,206,
      1,0,0,0,26,214,1,0,0,0,28,220,1,0,0,0,30,222,1,0,0,0,32,236,1,0,0,
      0,34,244,1,0,0,0,36,270,1,0,0,0,38,276,1,0,0,0,40,278,1,0,0,0,42,291,
      1,0,0,0,44,294,1,0,0,0,46,298,1,0,0,0,48,301,1,0,0,0,50,305,1,0,0,
      0,52,317,1,0,0,0,54,320,1,0,0,0,56,326,1,0,0,0,58,328,1,0,0,0,60,337,
      1,0,0,0,62,345,1,0,0,0,64,349,1,0,0,0,66,358,1,0,0,0,68,369,1,0,0,
      0,70,374,1,0,0,0,72,382,1,0,0,0,74,78,3,2,1,0,75,78,3,22,11,0,76,78,
      3,20,10,0,77,74,1,0,0,0,77,75,1,0,0,0,77,76,1,0,0,0,78,1,1,0,0,0,79,
      86,3,24,12,0,80,82,5,5,0,0,81,80,1,0,0,0,81,82,1,0,0,0,82,83,1,0,0,
      0,83,85,3,4,2,0,84,81,1,0,0,0,85,88,1,0,0,0,86,84,1,0,0,0,86,87,1,
      0,0,0,87,96,1,0,0,0,88,86,1,0,0,0,89,97,5,5,0,0,90,92,3,8,4,0,91,90,
      1,0,0,0,92,95,1,0,0,0,93,94,1,0,0,0,93,91,1,0,0,0,94,97,1,0,0,0,95,
      93,1,0,0,0,96,89,1,0,0,0,96,93,1,0,0,0,97,98,1,0,0,0,98,103,3,6,3,
      0,99,102,3,6,3,0,100,102,3,8,4,0,101,99,1,0,0,0,101,100,1,0,0,0,102,
      105,1,0,0,0,103,101,1,0,0,0,103,104,1,0,0,0,104,3,1,0,0,0,105,103,
      1,0,0,0,106,107,3,24,12,0,107,5,1,0,0,0,108,109,5,1,0,0,109,110,7,
      0,0,0,110,111,5,8,0,0,111,112,7,0,0,0,112,113,5,9,0,0,113,114,7,0,
      0,0,114,115,5,2,0,0,115,7,1,0,0,0,116,122,8,1,0,0,117,122,3,50,25,
      0,118,122,3,10,5,0,119,122,3,12,6,0,120,122,5,1,0,0,121,116,1,0,0,
      0,121,117,1,0,0,0,121,118,1,0,0,0,121,119,1,0,0,0,121,120,1,0,0,0,
      122,9,1,0,0,0,123,124,5,1,0,0,124,125,3,26,13,0,125,11,1,0,0,0,126,
      128,5,1,0,0,127,129,3,46,23,0,128,127,1,0,0,0,128,129,1,0,0,0,129,
      130,1,0,0,0,130,134,5,8,0,0,131,133,8,2,0,0,132,131,1,0,0,0,133,136,
      1,0,0,0,134,132,1,0,0,0,134,135,1,0,0,0,135,138,1,0,0,0,136,134,1,
      0,0,0,137,139,5,2,0,0,138,137,1,0,0,0,138,139,1,0,0,0,139,147,1,0,
      0,0,140,141,5,1,0,0,141,142,3,46,23,0,142,143,5,2,0,0,143,147,1,0,
      0,0,144,145,5,1,0,0,145,147,5,11,0,0,146,126,1,0,0,0,146,140,1,0,0,
      0,146,144,1,0,0,0,147,13,1,0,0,0,148,149,3,34,17,0,149,150,5,0,0,1,
      150,15,1,0,0,0,151,153,5,4,0,0,152,151,1,0,0,0,153,156,1,0,0,0,154,
      152,1,0,0,0,154,155,1,0,0,0,155,171,1,0,0,0,156,154,1,0,0,0,157,159,
      5,5,0,0,158,157,1,0,0,0,158,159,1,0,0,0,159,160,1,0,0,0,160,162,3,
      40,20,0,161,163,5,5,0,0,162,161,1,0,0,0,162,163,1,0,0,0,163,165,1,
      0,0,0,164,166,5,4,0,0,165,164,1,0,0,0,166,167,1,0,0,0,167,165,1,0,
      0,0,167,168,1,0,0,0,168,170,1,0,0,0,169,158,1,0,0,0,170,173,1,0,0,
      0,171,169,1,0,0,0,171,172,1,0,0,0,172,181,1,0,0,0,173,171,1,0,0,0,
      174,176,5,5,0,0,175,174,1,0,0,0,175,176,1,0,0,0,176,177,1,0,0,0,177,
      179,3,40,20,0,178,180,5,5,0,0,179,178,1,0,0,0,179,180,1,0,0,0,180,
      182,1,0,0,0,181,175,1,0,0,0,181,182,1,0,0,0,182,17,1,0,0,0,183,184,
      3,34,17,0,184,19,1,0,0,0,185,187,3,24,12,0,186,188,5,5,0,0,187,186,
      1,0,0,0,187,188,1,0,0,0,188,21,1,0,0,0,189,194,3,24,12,0,190,192,5,
      5,0,0,191,190,1,0,0,0,191,192,1,0,0,0,192,193,1,0,0,0,193,195,3,24,
      12,0,194,191,1,0,0,0,195,196,1,0,0,0,196,194,1,0,0,0,196,197,1,0,0,
      0,197,199,1,0,0,0,198,200,3,30,15,0,199,198,1,0,0,0,199,200,1,0,0,
      0,200,205,1,0,0,0,201,202,3,24,12,0,202,203,3,28,14,0,203,205,1,0,
      0,0,204,189,1,0,0,0,204,201,1,0,0,0,205,23,1,0,0,0,206,207,5,6,0,0,
      207,208,7,0,0,0,208,209,5,8,0,0,209,210,7,0,0,0,210,211,5,9,0,0,211,
      212,7,0,0,0,212,213,5,7,0,0,213,25,1,0,0,0,214,215,3,46,23,0,215,216,
      5,8,0,0,216,217,3,46,23,0,217,218,5,9,0,0,218,219,3,46,23,0,219,27,
      1,0,0,0,220,221,3,32,16,0,221,29,1,0,0,0,222,223,3,32,16,0,223,31,
      1,0,0,0,224,228,3,54,27,0,225,227,3,8,4,0,226,225,1,0,0,0,227,230,
      1,0,0,0,228,226,1,0,0,0,228,229,1,0,0,0,229,237,1,0,0,0,230,228,1,
      0,0,0,231,233,3,8,4,0,232,231,1,0,0,0,233,234,1,0,0,0,234,232,1,0,
      0,0,234,235,1,0,0,0,235,237,1,0,0,0,236,224,1,0,0,0,236,232,1,0,0,
      0,237,33,1,0,0,0,238,240,3,36,18,0,239,238,1,0,0,0,239,240,1,0,0,0,
      240,241,1,0,0,0,241,243,5,4,0,0,242,239,1,0,0,0,243,246,1,0,0,0,244,
      242,1,0,0,0,244,245,1,0,0,0,245,248,1,0,0,0,246,244,1,0,0,0,247,249,
      3,36,18,0,248,247,1,0,0,0,248,249,1,0,0,0,249,35,1,0,0,0,250,271,5,
      5,0,0,251,253,5,5,0,0,252,251,1,0,0,0,252,253,1,0,0,0,253,254,1,0,
      0,0,254,264,3,38,19,0,255,257,5,5,0,0,256,255,1,0,0,0,256,257,1,0,
      0,0,257,260,1,0,0,0,258,261,3,52,26,0,259,261,3,56,28,0,260,258,1,
      0,0,0,260,259,1,0,0,0,261,263,1,0,0,0,262,256,1,0,0,0,263,266,1,0,
      0,0,264,262,1,0,0,0,264,265,1,0,0,0,265,268,1,0,0,0,266,264,1,0,0,
      0,267,269,5,5,0,0,268,267,1,0,0,0,268,269,1,0,0,0,269,271,1,0,0,0,
      270,250,1,0,0,0,270,252,1,0,0,0,271,37,1,0,0,0,272,277,3,40,20,0,273,
      277,3,0,0,0,274,277,3,56,28,0,275,277,3,62,31,0,276,272,1,0,0,0,276,
      273,1,0,0,0,276,274,1,0,0,0,276,275,1,0,0,0,277,39,1,0,0,0,278,279,
      5,6,0,0,279,280,3,48,24,0,280,281,5,8,0,0,281,282,3,42,21,0,282,284,
      5,7,0,0,283,285,3,54,27,0,284,283,1,0,0,0,284,285,1,0,0,0,285,41,1,
      0,0,0,286,290,8,3,0,0,287,290,3,50,25,0,288,290,3,44,22,0,289,286,
      1,0,0,0,289,287,1,0,0,0,289,288,1,0,0,0,290,293,1,0,0,0,291,289,1,
      0,0,0,291,292,1,0,0,0,292,43,1,0,0,0,293,291,1,0,0,0,294,295,5,6,0,
      0,295,296,3,46,23,0,296,297,5,7,0,0,297,45,1,0,0,0,298,299,7,0,0,0,
      299,47,1,0,0,0,300,302,3,46,23,0,301,300,1,0,0,0,301,302,1,0,0,0,302,
      303,1,0,0,0,303,304,5,12,0,0,304,49,1,0,0,0,305,306,5,6,0,0,306,310,
      7,4,0,0,307,309,8,5,0,0,308,307,1,0,0,0,309,312,1,0,0,0,310,308,1,
      0,0,0,310,311,1,0,0,0,311,313,1,0,0,0,312,310,1,0,0,0,313,314,5,7,
      0,0,314,51,1,0,0,0,315,318,3,40,20,0,316,318,3,0,0,0,317,315,1,0,0,
      0,317,316,1,0,0,0,318,53,1,0,0,0,319,321,5,7,0,0,320,319,1,0,0,0,321,
      322,1,0,0,0,322,320,1,0,0,0,322,323,1,0,0,0,323,55,1,0,0,0,324,327,
      3,58,29,0,325,327,3,60,30,0,326,324,1,0,0,0,326,325,1,0,0,0,327,57,
      1,0,0,0,328,333,5,6,0,0,329,330,3,48,24,0,330,331,5,8,0,0,331,334,
      1,0,0,0,332,334,3,26,13,0,333,329,1,0,0,0,333,332,1,0,0,0,334,335,
      1,0,0,0,335,336,3,42,21,0,336,59,1,0,0,0,337,341,5,6,0,0,338,340,8,
      6,0,0,339,338,1,0,0,0,340,343,1,0,0,0,341,339,1,0,0,0,341,342,1,0,
      0,0,342,61,1,0,0,0,343,341,1,0,0,0,344,346,8,6,0,0,345,344,1,0,0,0,
      346,347,1,0,0,0,347,345,1,0,0,0,347,348,1,0,0,0,348,63,1,0,0,0,349,
      350,3,34,17,0,350,351,5,0,0,1,351,65,1,0,0,0,352,357,3,40,20,0,353,
      357,3,70,35,0,354,357,3,56,28,0,355,357,8,7,0,0,356,352,1,0,0,0,356,
      353,1,0,0,0,356,354,1,0,0,0,356,355,1,0,0,0,357,360,1,0,0,0,358,356,
      1,0,0,0,358,359,1,0,0,0,359,361,1,0,0,0,360,358,1,0,0,0,361,362,5,
      0,0,1,362,67,1,0,0,0,363,368,3,0,0,0,364,368,3,72,36,0,365,368,3,56,
      28,0,366,368,8,7,0,0,367,363,1,0,0,0,367,364,1,0,0,0,367,365,1,0,0,
      0,367,366,1,0,0,0,368,371,1,0,0,0,369,367,1,0,0,0,369,370,1,0,0,0,
      370,372,1,0,0,0,371,369,1,0,0,0,372,373,5,0,0,1,373,69,1,0,0,0,374,
      375,5,6,0,0,375,379,3,46,23,0,376,378,8,6,0,0,377,376,1,0,0,0,378,
      381,1,0,0,0,379,377,1,0,0,0,379,380,1,0,0,0,380,71,1,0,0,0,381,379,
      1,0,0,0,382,383,5,6,0,0,383,384,3,48,24,0,384,390,5,8,0,0,385,389,
      8,3,0,0,386,389,3,50,25,0,387,389,3,44,22,0,388,385,1,0,0,0,388,386,
      1,0,0,0,388,387,1,0,0,0,389,392,1,0,0,0,390,388,1,0,0,0,390,391,1,
      0,0,0,391,396,1,0,0,0,392,390,1,0,0,0,393,395,5,7,0,0,394,393,1,0,
      0,0,395,398,1,0,0,0,396,394,1,0,0,0,396,397,1,0,0,0,397,73,1,0,0,0,
      398,396,1,0,0,0,57,77,81,86,93,96,101,103,121,128,134,138,146,154,
      158,162,167,171,175,179,181,187,191,196,199,204,228,234,236,239,244,
      248,252,256,260,264,268,270,276,284,289,291,301,310,317,322,326,333,
      341,347,356,358,367,369,379,388,390,396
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
  MetadataKeyContext? key;
  TerminalNode? TAG_OPEN() => getToken(LRCEnhancedParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(LRCEnhancedParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(LRCEnhancedParser.TOKEN_TAG_CLOSE, 0);
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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

class MetadataKeyContext extends ParserRuleContext {
  TerminalNode? ID_KEY() => getToken(LRCEnhancedParser.TOKEN_ID_KEY, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  MetadataKeyContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataKey;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCEnhancedParserVisitor<T>) {
     return visitor.visitMetadataKey(this);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
