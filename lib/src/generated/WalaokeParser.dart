// Generated from grammars/walaoke/WalaokeParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'WalaokeParserVisitor.dart';
import 'WalaokeParserBaseVisitor.dart';
const int RULE_walaokeFile = 0, RULE_lineLevelTimeLine = 1, RULE_singer = 2,
          RULE_lrcFile = 3, RULE_idSection = 4, RULE_timeSection = 5, RULE_timedLine = 6,
          RULE_emptyContentTimeLine = 7, RULE_timeTag = 8, RULE_clockFields = 9,
          RULE_lyrics1 = 10, RULE_lyrics2 = 11, RULE_lineText = 12, RULE_lyrics = 13,
          RULE_lines = 14, RULE_line = 15, RULE_entry = 16, RULE_idLine = 17,
          RULE_idValue = 18, RULE_numericAnnotation = 19, RULE_number = 20,
          RULE_annotation = 21, RULE_mergedLine = 22, RULE_extraClosingBracket = 23,
          RULE_brokenTag = 24, RULE_missingClosingBracket = 25, RULE_incompleteTag = 26,
          RULE_unexpectedText = 27, RULE_document = 28, RULE_metadataDocument = 29,
          RULE_lyricsDocument = 30, RULE_skippedClock = 31, RULE_skippedId = 32;
class WalaokeParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_VOICE = 1, TOKEN_BOM = 2, TOKEN_NEWLINE = 3, TOKEN_SPACE = 4,
                   TOKEN_TAG_OPEN = 5, TOKEN_TAG_CLOSE = 6, TOKEN_COLON = 7,
                   TOKEN_DOT = 8, TOKEN_DIGIT = 9, TOKEN_TIME_NUM = 10,
                   TOKEN_ID_KEY = 11, TOKEN_LYRICS_TEXT = 12;

  @override
  final List<String> ruleNames = [
    'walaokeFile', 'lineLevelTimeLine', 'singer', 'lrcFile', 'idSection',
    'timeSection', 'timedLine', 'emptyContentTimeLine', 'timeTag', 'clockFields',
    'lyrics1', 'lyrics2', 'lineText', 'lyrics', 'lines', 'line', 'entry',
    'idLine', 'idValue', 'numericAnnotation', 'number', 'annotation', 'mergedLine',
    'extraClosingBracket', 'brokenTag', 'missingClosingBracket', 'incompleteTag',
    'unexpectedText', 'document', 'metadataDocument', 'lyricsDocument',
    'skippedClock', 'skippedId'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, null, "'\\uFEFF'", null, null, "'['", "']'", "':'", "'.'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "VOICE", "BOM", "NEWLINE", "SPACE", "TAG_OPEN", "TAG_CLOSE",
      "COLON", "DOT", "DIGIT", "TIME_NUM", "ID_KEY", "LYRICS_TEXT"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'WalaokeParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  WalaokeParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  WalaokeFileContext walaokeFile() {
    dynamic _localctx = WalaokeFileContext(context, state);
    enterRule(_localctx, 0, RULE_walaokeFile);
    try {
      enterOuterAlt(_localctx, 1);
      state = 66;
      lrcFile();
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
    enterRule(_localctx, 2, RULE_lineLevelTimeLine);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 68;
      timeTag();
      state = 75;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 70;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 69;
            match(TOKEN_SPACE);
          }

          state = 72;
          timeTag();
        }
        state = 77;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      }
      state = 82;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 3, context)) {
      case 1:
        state = 79;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 78;
          match(TOKEN_SPACE);
        }

        state = 81;
        singer();
        break;
      }
      state = 87;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 84;
          lyrics();
        }
        state = 89;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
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

  SingerContext singer() {
    dynamic _localctx = SingerContext(context, state);
    enterRule(_localctx, 4, RULE_singer);
    try {
      enterOuterAlt(_localctx, 1);
      state = 90;
      match(TOKEN_VOICE);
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
    enterRule(_localctx, 6, RULE_lrcFile);
    try {
      enterOuterAlt(_localctx, 1);
      state = 92;
      lines();
      state = 93;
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
    enterRule(_localctx, 8, RULE_idSection);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 98;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 95;
        match(TOKEN_NEWLINE);
        state = 100;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 115;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 102;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 101;
            match(TOKEN_SPACE);
          }

          state = 104;
          idLine();
          state = 106;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 105;
            match(TOKEN_SPACE);
          }

          state = 109;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 108;
            match(TOKEN_NEWLINE);
            state = 111;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 117;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
      }
      state = 125;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 119;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 118;
          match(TOKEN_SPACE);
        }

        state = 121;
        idLine();
        state = 123;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 122;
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
    enterRule(_localctx, 10, RULE_timeSection);
    try {
      enterOuterAlt(_localctx, 1);
      state = 127;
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

  TimedLineContext timedLine() {
    dynamic _localctx = TimedLineContext(context, state);
    enterRule(_localctx, 12, RULE_timedLine);
    try {
      state = 131;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 13, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 129;
        lineLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 130;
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

  EmptyContentTimeLineContext emptyContentTimeLine() {
    dynamic _localctx = EmptyContentTimeLineContext(context, state);
    enterRule(_localctx, 14, RULE_emptyContentTimeLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 133;
      timeTag();
      state = 135;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 14, context)) {
      case 1:
        state = 134;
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

  TimeTagContext timeTag() {
    dynamic _localctx = TimeTagContext(context, state);
    enterRule(_localctx, 16, RULE_timeTag);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 137;
      match(TOKEN_TAG_OPEN);
      state = 138;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 139;
      match(TOKEN_COLON);
      state = 140;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 141;
      match(TOKEN_DOT);
      state = 142;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 143;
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
    enterRule(_localctx, 18, RULE_clockFields);
    try {
      enterOuterAlt(_localctx, 1);
      state = 145;
      number();
      state = 146;
      match(TOKEN_COLON);
      state = 147;
      number();
      state = 148;
      match(TOKEN_DOT);
      state = 149;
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
    enterRule(_localctx, 20, RULE_lyrics1);
    try {
      enterOuterAlt(_localctx, 1);
      state = 151;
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
    enterRule(_localctx, 22, RULE_lyrics2);
    try {
      enterOuterAlt(_localctx, 1);
      state = 153;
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
    enterRule(_localctx, 24, RULE_lineText);
    int _la;
    try {
      state = 167;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 17, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 155;
        extraClosingBracket();
        state = 159;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
          state = 156;
          lyrics();
          state = 161;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 163;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        do {
          state = 162;
          lyrics();
          state = 165;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
        } while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0));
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

  LyricsContext lyrics() {
    dynamic _localctx = LyricsContext(context, state);
    enterRule(_localctx, 26, RULE_lyrics);
    int _la;
    try {
      state = 171;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_VOICE:
      case TOKEN_BOM:
      case TOKEN_SPACE:
      case TOKEN_TAG_CLOSE:
      case TOKEN_COLON:
      case TOKEN_DOT:
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
      case TOKEN_ID_KEY:
      case TOKEN_LYRICS_TEXT:
        enterOuterAlt(_localctx, 1);
        state = 169;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        break;
      case TOKEN_TAG_OPEN:
        enterOuterAlt(_localctx, 2);
        state = 170;
        annotation();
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

  LinesContext lines() {
    dynamic _localctx = LinesContext(context, state);
    enterRule(_localctx, 28, RULE_lines);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 179;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 20, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 174;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
            state = 173;
            line();
          }

          state = 176;
          match(TOKEN_NEWLINE);
        }
        state = 181;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 20, context);
      }
      state = 183;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
        state = 182;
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
    enterRule(_localctx, 30, RULE_line);
    int _la;
    try {
      int _alt;
      state = 205;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 185;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 187;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 22, context)) {
        case 1:
          state = 186;
          match(TOKEN_SPACE);
          break;
        }
        state = 189;
        entry();
        state = 199;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 191;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 190;
              match(TOKEN_SPACE);
            }

            state = 195;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 24, context)) {
            case 1:
              state = 193;
              mergedLine();
              break;
            case 2:
              state = 194;
              brokenTag();
              break;
            }
          }
          state = 201;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        }
        state = 203;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 202;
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
    enterRule(_localctx, 32, RULE_entry);
    try {
      state = 211;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 28, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 207;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 208;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 209;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 210;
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
    enterRule(_localctx, 34, RULE_idLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 213;
      match(TOKEN_TAG_OPEN);
      state = 214;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 215;
      match(TOKEN_COLON);
      state = 216;
      idValue();
      state = 217;
      match(TOKEN_TAG_CLOSE);
      state = 219;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 29, context)) {
      case 1:
        state = 218;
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
    enterRule(_localctx, 36, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 226;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 31, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 224;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 30, context)) {
          case 1:
            state = 221;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 104) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 222;
            annotation();
            break;
          case 3:
            state = 223;
            numericAnnotation();
            break;
          }
        }
        state = 228;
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

  NumericAnnotationContext numericAnnotation() {
    dynamic _localctx = NumericAnnotationContext(context, state);
    enterRule(_localctx, 38, RULE_numericAnnotation);
    try {
      enterOuterAlt(_localctx, 1);
      state = 229;
      match(TOKEN_TAG_OPEN);
      state = 230;
      number();
      state = 231;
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
    enterRule(_localctx, 40, RULE_number);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 233;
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
    enterRule(_localctx, 42, RULE_annotation);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 235;
      match(TOKEN_TAG_OPEN);
      state = 236;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 240;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 7958) != 0)) {
        state = 237;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 232) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 242;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 243;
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
    enterRule(_localctx, 44, RULE_mergedLine);
    try {
      state = 247;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 33, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 245;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 246;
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
    enterRule(_localctx, 46, RULE_extraClosingBracket);
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 250;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 249;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 252;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 34, context);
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
    enterRule(_localctx, 48, RULE_brokenTag);
    try {
      state = 256;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 35, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 254;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 255;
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
    enterRule(_localctx, 50, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 258;
      match(TOKEN_TAG_OPEN);
      state = 262;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 259;
        match(TOKEN_ID_KEY);
        state = 260;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 261;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 264;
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
    enterRule(_localctx, 52, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 266;
      match(TOKEN_TAG_OPEN);
      state = 270;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 37, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 267;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 272;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 37, context);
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
    enterRule(_localctx, 54, RULE_unexpectedText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 274;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 273;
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
        state = 276;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 38, context);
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
    enterRule(_localctx, 56, RULE_document);
    try {
      enterOuterAlt(_localctx, 1);
      state = 278;
      lines();
      state = 279;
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
    enterRule(_localctx, 58, RULE_metadataDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 287;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8190) != 0)) {
        state = 285;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 39, context)) {
        case 1:
          state = 281;
          idLine();
          break;
        case 2:
          state = 282;
          skippedClock();
          break;
        case 3:
          state = 283;
          brokenTag();
          break;
        case 4:
          state = 284;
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
        state = 289;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 290;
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
    enterRule(_localctx, 60, RULE_lyricsDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 298;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8190) != 0)) {
        state = 296;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 41, context)) {
        case 1:
          state = 292;
          timedLine();
          break;
        case 2:
          state = 293;
          skippedId();
          break;
        case 3:
          state = 294;
          brokenTag();
          break;
        case 4:
          state = 295;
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
        state = 300;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 301;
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
    enterRule(_localctx, 62, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 303;
      match(TOKEN_TAG_OPEN);
      state = 304;
      number();
      state = 308;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 43, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 305;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 310;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 43, context);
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
    enterRule(_localctx, 64, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 311;
      match(TOKEN_TAG_OPEN);
      state = 312;
      match(TOKEN_ID_KEY);
      state = 313;
      match(TOKEN_COLON);
      state = 319;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 45, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 317;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 44, context)) {
          case 1:
            state = 314;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 104) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 315;
            annotation();
            break;
          case 3:
            state = 316;
            numericAnnotation();
            break;
          }
        }
        state = 321;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 45, context);
      }
      state = 325;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 46, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 322;
          match(TOKEN_TAG_CLOSE);
        }
        state = 327;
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

  static const List<int> _serializedATN = [
      4,1,12,329,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,2,30,7,30,2,31,7,31,2,32,7,32,1,0,1,0,1,1,1,
      1,3,1,71,8,1,1,1,5,1,74,8,1,10,1,12,1,77,9,1,1,1,3,1,80,8,1,1,1,3,
      1,83,8,1,1,1,5,1,86,8,1,10,1,12,1,89,9,1,1,2,1,2,1,3,1,3,1,3,1,4,5,
      4,97,8,4,10,4,12,4,100,9,4,1,4,3,4,103,8,4,1,4,1,4,3,4,107,8,4,1,4,
      4,4,110,8,4,11,4,12,4,111,5,4,114,8,4,10,4,12,4,117,9,4,1,4,3,4,120,
      8,4,1,4,1,4,3,4,124,8,4,3,4,126,8,4,1,5,1,5,1,6,1,6,3,6,132,8,6,1,
      7,1,7,3,7,136,8,7,1,8,1,8,1,8,1,8,1,8,1,8,1,8,1,8,1,9,1,9,1,9,1,9,
      1,9,1,9,1,10,1,10,1,11,1,11,1,12,1,12,5,12,158,8,12,10,12,12,12,161,
      9,12,1,12,4,12,164,8,12,11,12,12,12,165,3,12,168,8,12,1,13,1,13,3,
      13,172,8,13,1,14,3,14,175,8,14,1,14,5,14,178,8,14,10,14,12,14,181,
      9,14,1,14,3,14,184,8,14,1,15,1,15,3,15,188,8,15,1,15,1,15,3,15,192,
      8,15,1,15,1,15,3,15,196,8,15,5,15,198,8,15,10,15,12,15,201,9,15,1,
      15,3,15,204,8,15,3,15,206,8,15,1,16,1,16,1,16,1,16,3,16,212,8,16,1,
      17,1,17,1,17,1,17,1,17,1,17,3,17,220,8,17,1,18,1,18,1,18,5,18,225,
      8,18,10,18,12,18,228,9,18,1,19,1,19,1,19,1,19,1,20,1,20,1,21,1,21,
      1,21,5,21,239,8,21,10,21,12,21,242,9,21,1,21,1,21,1,22,1,22,3,22,248,
      8,22,1,23,4,23,251,8,23,11,23,12,23,252,1,24,1,24,3,24,257,8,24,1,
      25,1,25,1,25,1,25,3,25,263,8,25,1,25,1,25,1,26,1,26,5,26,269,8,26,
      10,26,12,26,272,9,26,1,27,4,27,275,8,27,11,27,12,27,276,1,28,1,28,
      1,28,1,29,1,29,1,29,1,29,5,29,286,8,29,10,29,12,29,289,9,29,1,29,1,
      29,1,30,1,30,1,30,1,30,5,30,297,8,30,10,30,12,30,300,9,30,1,30,1,30,
      1,31,1,31,1,31,5,31,307,8,31,10,31,12,31,310,9,31,1,32,1,32,1,32,1,
      32,1,32,1,32,5,32,318,8,32,10,32,12,32,321,9,32,1,32,5,32,324,8,32,
      10,32,12,32,327,9,32,1,32,0,0,33,0,2,4,6,8,10,12,14,16,18,20,22,24,
      26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64,0,6,1,
      0,9,10,2,0,3,3,5,5,2,0,3,3,5,6,1,0,11,12,2,0,3,3,5,7,1,0,5,5,350,0,
      66,1,0,0,0,2,68,1,0,0,0,4,90,1,0,0,0,6,92,1,0,0,0,8,98,1,0,0,0,10,
      127,1,0,0,0,12,131,1,0,0,0,14,133,1,0,0,0,16,137,1,0,0,0,18,145,1,
      0,0,0,20,151,1,0,0,0,22,153,1,0,0,0,24,167,1,0,0,0,26,171,1,0,0,0,
      28,179,1,0,0,0,30,205,1,0,0,0,32,211,1,0,0,0,34,213,1,0,0,0,36,226,
      1,0,0,0,38,229,1,0,0,0,40,233,1,0,0,0,42,235,1,0,0,0,44,247,1,0,0,
      0,46,250,1,0,0,0,48,256,1,0,0,0,50,258,1,0,0,0,52,266,1,0,0,0,54,274,
      1,0,0,0,56,278,1,0,0,0,58,287,1,0,0,0,60,298,1,0,0,0,62,303,1,0,0,
      0,64,311,1,0,0,0,66,67,3,6,3,0,67,1,1,0,0,0,68,75,3,16,8,0,69,71,5,
      4,0,0,70,69,1,0,0,0,70,71,1,0,0,0,71,72,1,0,0,0,72,74,3,16,8,0,73,
      70,1,0,0,0,74,77,1,0,0,0,75,73,1,0,0,0,75,76,1,0,0,0,76,82,1,0,0,0,
      77,75,1,0,0,0,78,80,5,4,0,0,79,78,1,0,0,0,79,80,1,0,0,0,80,81,1,0,
      0,0,81,83,3,4,2,0,82,79,1,0,0,0,82,83,1,0,0,0,83,87,1,0,0,0,84,86,
      3,26,13,0,85,84,1,0,0,0,86,89,1,0,0,0,87,85,1,0,0,0,87,88,1,0,0,0,
      88,3,1,0,0,0,89,87,1,0,0,0,90,91,5,1,0,0,91,5,1,0,0,0,92,93,3,28,14,
      0,93,94,5,0,0,1,94,7,1,0,0,0,95,97,5,3,0,0,96,95,1,0,0,0,97,100,1,
      0,0,0,98,96,1,0,0,0,98,99,1,0,0,0,99,115,1,0,0,0,100,98,1,0,0,0,101,
      103,5,4,0,0,102,101,1,0,0,0,102,103,1,0,0,0,103,104,1,0,0,0,104,106,
      3,34,17,0,105,107,5,4,0,0,106,105,1,0,0,0,106,107,1,0,0,0,107,109,
      1,0,0,0,108,110,5,3,0,0,109,108,1,0,0,0,110,111,1,0,0,0,111,109,1,
      0,0,0,111,112,1,0,0,0,112,114,1,0,0,0,113,102,1,0,0,0,114,117,1,0,
      0,0,115,113,1,0,0,0,115,116,1,0,0,0,116,125,1,0,0,0,117,115,1,0,0,
      0,118,120,5,4,0,0,119,118,1,0,0,0,119,120,1,0,0,0,120,121,1,0,0,0,
      121,123,3,34,17,0,122,124,5,4,0,0,123,122,1,0,0,0,123,124,1,0,0,0,
      124,126,1,0,0,0,125,119,1,0,0,0,125,126,1,0,0,0,126,9,1,0,0,0,127,
      128,3,28,14,0,128,11,1,0,0,0,129,132,3,2,1,0,130,132,3,14,7,0,131,
      129,1,0,0,0,131,130,1,0,0,0,132,13,1,0,0,0,133,135,3,16,8,0,134,136,
      5,4,0,0,135,134,1,0,0,0,135,136,1,0,0,0,136,15,1,0,0,0,137,138,5,5,
      0,0,138,139,7,0,0,0,139,140,5,7,0,0,140,141,7,0,0,0,141,142,5,8,0,
      0,142,143,7,0,0,0,143,144,5,6,0,0,144,17,1,0,0,0,145,146,3,40,20,0,
      146,147,5,7,0,0,147,148,3,40,20,0,148,149,5,8,0,0,149,150,3,40,20,
      0,150,19,1,0,0,0,151,152,3,24,12,0,152,21,1,0,0,0,153,154,3,24,12,
      0,154,23,1,0,0,0,155,159,3,46,23,0,156,158,3,26,13,0,157,156,1,0,0,
      0,158,161,1,0,0,0,159,157,1,0,0,0,159,160,1,0,0,0,160,168,1,0,0,0,
      161,159,1,0,0,0,162,164,3,26,13,0,163,162,1,0,0,0,164,165,1,0,0,0,
      165,163,1,0,0,0,165,166,1,0,0,0,166,168,1,0,0,0,167,155,1,0,0,0,167,
      163,1,0,0,0,168,25,1,0,0,0,169,172,8,1,0,0,170,172,3,42,21,0,171,169,
      1,0,0,0,171,170,1,0,0,0,172,27,1,0,0,0,173,175,3,30,15,0,174,173,1,
      0,0,0,174,175,1,0,0,0,175,176,1,0,0,0,176,178,5,3,0,0,177,174,1,0,
      0,0,178,181,1,0,0,0,179,177,1,0,0,0,179,180,1,0,0,0,180,183,1,0,0,
      0,181,179,1,0,0,0,182,184,3,30,15,0,183,182,1,0,0,0,183,184,1,0,0,
      0,184,29,1,0,0,0,185,206,5,4,0,0,186,188,5,4,0,0,187,186,1,0,0,0,187,
      188,1,0,0,0,188,189,1,0,0,0,189,199,3,32,16,0,190,192,5,4,0,0,191,
      190,1,0,0,0,191,192,1,0,0,0,192,195,1,0,0,0,193,196,3,44,22,0,194,
      196,3,48,24,0,195,193,1,0,0,0,195,194,1,0,0,0,196,198,1,0,0,0,197,
      191,1,0,0,0,198,201,1,0,0,0,199,197,1,0,0,0,199,200,1,0,0,0,200,203,
      1,0,0,0,201,199,1,0,0,0,202,204,5,4,0,0,203,202,1,0,0,0,203,204,1,
      0,0,0,204,206,1,0,0,0,205,185,1,0,0,0,205,187,1,0,0,0,206,31,1,0,0,
      0,207,212,3,34,17,0,208,212,3,12,6,0,209,212,3,48,24,0,210,212,3,54,
      27,0,211,207,1,0,0,0,211,208,1,0,0,0,211,209,1,0,0,0,211,210,1,0,0,
      0,212,33,1,0,0,0,213,214,5,5,0,0,214,215,5,11,0,0,215,216,5,7,0,0,
      216,217,3,36,18,0,217,219,5,6,0,0,218,220,3,46,23,0,219,218,1,0,0,
      0,219,220,1,0,0,0,220,35,1,0,0,0,221,225,8,2,0,0,222,225,3,42,21,0,
      223,225,3,38,19,0,224,221,1,0,0,0,224,222,1,0,0,0,224,223,1,0,0,0,
      225,228,1,0,0,0,226,224,1,0,0,0,226,227,1,0,0,0,227,37,1,0,0,0,228,
      226,1,0,0,0,229,230,5,5,0,0,230,231,3,40,20,0,231,232,5,6,0,0,232,
      39,1,0,0,0,233,234,7,0,0,0,234,41,1,0,0,0,235,236,5,5,0,0,236,240,
      7,3,0,0,237,239,8,4,0,0,238,237,1,0,0,0,239,242,1,0,0,0,240,238,1,
      0,0,0,240,241,1,0,0,0,241,243,1,0,0,0,242,240,1,0,0,0,243,244,5,6,
      0,0,244,43,1,0,0,0,245,248,3,34,17,0,246,248,3,12,6,0,247,245,1,0,
      0,0,247,246,1,0,0,0,248,45,1,0,0,0,249,251,5,6,0,0,250,249,1,0,0,0,
      251,252,1,0,0,0,252,250,1,0,0,0,252,253,1,0,0,0,253,47,1,0,0,0,254,
      257,3,50,25,0,255,257,3,52,26,0,256,254,1,0,0,0,256,255,1,0,0,0,257,
      49,1,0,0,0,258,262,5,5,0,0,259,260,5,11,0,0,260,263,5,7,0,0,261,263,
      3,18,9,0,262,259,1,0,0,0,262,261,1,0,0,0,263,264,1,0,0,0,264,265,3,
      36,18,0,265,51,1,0,0,0,266,270,5,5,0,0,267,269,8,1,0,0,268,267,1,0,
      0,0,269,272,1,0,0,0,270,268,1,0,0,0,270,271,1,0,0,0,271,53,1,0,0,0,
      272,270,1,0,0,0,273,275,8,1,0,0,274,273,1,0,0,0,275,276,1,0,0,0,276,
      274,1,0,0,0,276,277,1,0,0,0,277,55,1,0,0,0,278,279,3,28,14,0,279,280,
      5,0,0,1,280,57,1,0,0,0,281,286,3,34,17,0,282,286,3,62,31,0,283,286,
      3,48,24,0,284,286,8,5,0,0,285,281,1,0,0,0,285,282,1,0,0,0,285,283,
      1,0,0,0,285,284,1,0,0,0,286,289,1,0,0,0,287,285,1,0,0,0,287,288,1,
      0,0,0,288,290,1,0,0,0,289,287,1,0,0,0,290,291,5,0,0,1,291,59,1,0,0,
      0,292,297,3,12,6,0,293,297,3,64,32,0,294,297,3,48,24,0,295,297,8,5,
      0,0,296,292,1,0,0,0,296,293,1,0,0,0,296,294,1,0,0,0,296,295,1,0,0,
      0,297,300,1,0,0,0,298,296,1,0,0,0,298,299,1,0,0,0,299,301,1,0,0,0,
      300,298,1,0,0,0,301,302,5,0,0,1,302,61,1,0,0,0,303,304,5,5,0,0,304,
      308,3,40,20,0,305,307,8,1,0,0,306,305,1,0,0,0,307,310,1,0,0,0,308,
      306,1,0,0,0,308,309,1,0,0,0,309,63,1,0,0,0,310,308,1,0,0,0,311,312,
      5,5,0,0,312,313,5,11,0,0,313,319,5,7,0,0,314,318,8,2,0,0,315,318,3,
      42,21,0,316,318,3,38,19,0,317,314,1,0,0,0,317,315,1,0,0,0,317,316,
      1,0,0,0,318,321,1,0,0,0,319,317,1,0,0,0,319,320,1,0,0,0,320,325,1,
      0,0,0,321,319,1,0,0,0,322,324,5,6,0,0,323,322,1,0,0,0,324,327,1,0,
      0,0,325,323,1,0,0,0,325,326,1,0,0,0,326,65,1,0,0,0,327,325,1,0,0,0,
      47,70,75,79,82,87,98,102,106,111,115,119,123,125,131,135,159,165,167,
      171,174,179,183,187,191,195,199,203,205,211,219,224,226,240,247,252,
      256,262,270,276,285,287,296,298,308,317,319,325
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class WalaokeFileContext extends ParserRuleContext {
  LrcFileContext? lrcFile() => getRuleContext<LrcFileContext>(0);
  WalaokeFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_walaokeFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitWalaokeFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineLevelTimeLineContext extends ParserRuleContext {
  List<TimeTagContext> timeTags() => getRuleContexts<TimeTagContext>();
  TimeTagContext? timeTag(int i) => getRuleContext<TimeTagContext>(i);
  SingerContext? singer() => getRuleContext<SingerContext>(0);
  List<LyricsContext> lyricss() => getRuleContexts<LyricsContext>();
  LyricsContext? lyrics(int i) => getRuleContext<LyricsContext>(i);
  List<TerminalNode> SPACEs() => getTokens(WalaokeParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(WalaokeParser.TOKEN_SPACE, i);
  LineLevelTimeLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lineLevelTimeLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitLineLevelTimeLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SingerContext extends ParserRuleContext {
  TerminalNode? VOICE() => getToken(WalaokeParser.TOKEN_VOICE, 0);
  SingerContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_singer;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitSinger(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LrcFileContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(WalaokeParser.TOKEN_EOF, 0);
  LrcFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lrcFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitLrcFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdSectionContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<TerminalNode> SPACEs() => getTokens(WalaokeParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(WalaokeParser.TOKEN_SPACE, i);
  IdSectionContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idSection;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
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
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitTimeSection(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimedLineContext extends ParserRuleContext {
  LineLevelTimeLineContext? lineLevelTimeLine() => getRuleContext<LineLevelTimeLineContext>(0);
  EmptyContentTimeLineContext? emptyContentTimeLine() => getRuleContext<EmptyContentTimeLineContext>(0);
  TimedLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timedLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitTimedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class EmptyContentTimeLineContext extends ParserRuleContext {
  TimeTagContext? timeTag() => getRuleContext<TimeTagContext>(0);
  TerminalNode? SPACE() => getToken(WalaokeParser.TOKEN_SPACE, 0);
  EmptyContentTimeLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_emptyContentTimeLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitEmptyContentTimeLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class TimeTagContext extends ParserRuleContext {
  Token? min;
  Token? sec;
  Token? ms;
  TerminalNode? TAG_OPEN() => getToken(WalaokeParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  TerminalNode? DOT() => getToken(WalaokeParser.TOKEN_DOT, 0);
  TerminalNode? TAG_CLOSE() => getToken(WalaokeParser.TOKEN_TAG_CLOSE, 0);
  List<TerminalNode> DIGITs() => getTokens(WalaokeParser.TOKEN_DIGIT);
  TerminalNode? DIGIT(int i) => getToken(WalaokeParser.TOKEN_DIGIT, i);
  List<TerminalNode> TIME_NUMs() => getTokens(WalaokeParser.TOKEN_TIME_NUM);
  TerminalNode? TIME_NUM(int i) => getToken(WalaokeParser.TOKEN_TIME_NUM, i);
  TimeTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timeTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitTimeTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ClockFieldsContext extends ParserRuleContext {
  List<NumberContext> numbers() => getRuleContexts<NumberContext>();
  NumberContext? number(int i) => getRuleContext<NumberContext>(i);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  TerminalNode? DOT() => getToken(WalaokeParser.TOKEN_DOT, 0);
  ClockFieldsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_clockFields;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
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
    if (visitor is WalaokeParserVisitor<T>) {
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
    if (visitor is WalaokeParserVisitor<T>) {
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
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitLineText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(WalaokeParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? NEWLINE() => getToken(WalaokeParser.TOKEN_NEWLINE, 0);
  AnnotationContext? annotation() => getRuleContext<AnnotationContext>(0);
  LyricsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyrics;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitLyrics(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LinesContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  List<LineContext> lines() => getRuleContexts<LineContext>();
  LineContext? line(int i) => getRuleContext<LineContext>(i);
  LinesContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lines;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitLines(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineContext extends ParserRuleContext {
  List<TerminalNode> SPACEs() => getTokens(WalaokeParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(WalaokeParser.TOKEN_SPACE, i);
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
    if (visitor is WalaokeParserVisitor<T>) {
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
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitEntry(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdLineContext extends ParserRuleContext {
  Token? key;
  TerminalNode? TAG_OPEN() => getToken(WalaokeParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(WalaokeParser.TOKEN_TAG_CLOSE, 0);
  TerminalNode? ID_KEY() => getToken(WalaokeParser.TOKEN_ID_KEY, 0);
  ExtraClosingBracketContext? extraClosingBracket() => getRuleContext<ExtraClosingBracketContext>(0);
  IdLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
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
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(WalaokeParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(WalaokeParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  IdValueContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idValue;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitIdValue(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumericAnnotationContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(WalaokeParser.TOKEN_TAG_OPEN, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(WalaokeParser.TOKEN_TAG_CLOSE, 0);
  NumericAnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_numericAnnotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitNumericAnnotation(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumberContext extends ParserRuleContext {
  TerminalNode? DIGIT() => getToken(WalaokeParser.TOKEN_DIGIT, 0);
  TerminalNode? TIME_NUM() => getToken(WalaokeParser.TOKEN_TIME_NUM, 0);
  NumberContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_number;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitNumber(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class AnnotationContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(WalaokeParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(WalaokeParser.TOKEN_TAG_CLOSE, i);
  TerminalNode? ID_KEY() => getToken(WalaokeParser.TOKEN_ID_KEY, 0);
  TerminalNode? LYRICS_TEXT() => getToken(WalaokeParser.TOKEN_LYRICS_TEXT, 0);
  List<TerminalNode> COLONs() => getTokens(WalaokeParser.TOKEN_COLON);
  TerminalNode? COLON(int i) => getToken(WalaokeParser.TOKEN_COLON, i);
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  AnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_annotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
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
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitMergedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ExtraClosingBracketContext extends ParserRuleContext {
  List<TerminalNode> TAG_CLOSEs() => getTokens(WalaokeParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(WalaokeParser.TOKEN_TAG_CLOSE, i);
  ExtraClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_extraClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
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
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitBrokenTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingClosingBracketContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(WalaokeParser.TOKEN_TAG_OPEN, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? ID_KEY() => getToken(WalaokeParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  MissingClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitMissingClosingBracket(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteTagContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  IncompleteTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitIncompleteTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class UnexpectedTextContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  UnexpectedTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_unexpectedText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitUnexpectedText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class DocumentContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(WalaokeParser.TOKEN_EOF, 0);
  DocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_document;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MetadataDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(WalaokeParser.TOKEN_EOF, 0);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<SkippedClockContext> skippedClocks() => getRuleContexts<SkippedClockContext>();
  SkippedClockContext? skippedClock(int i) => getRuleContext<SkippedClockContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  MetadataDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitMetadataDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(WalaokeParser.TOKEN_EOF, 0);
  List<TimedLineContext> timedLines() => getRuleContexts<TimedLineContext>();
  TimedLineContext? timedLine(int i) => getRuleContext<TimedLineContext>(i);
  List<SkippedIdContext> skippedIds() => getRuleContexts<SkippedIdContext>();
  SkippedIdContext? skippedId(int i) => getRuleContext<SkippedIdContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  LyricsDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyricsDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitLyricsDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedClockContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  SkippedClockContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedClock;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitSkippedClock(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedIdContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  TerminalNode? ID_KEY() => getToken(WalaokeParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  List<AnnotationContext> annotations() => getRuleContexts<AnnotationContext>();
  AnnotationContext? annotation(int i) => getRuleContext<AnnotationContext>(i);
  List<NumericAnnotationContext> numericAnnotations() => getRuleContexts<NumericAnnotationContext>();
  NumericAnnotationContext? numericAnnotation(int i) => getRuleContext<NumericAnnotationContext>(i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(WalaokeParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(WalaokeParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(WalaokeParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(WalaokeParser.TOKEN_NEWLINE, i);
  SkippedIdContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedId;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitSkippedId(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
