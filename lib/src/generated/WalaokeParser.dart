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
          RULE_unexpectedText = 27;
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
    'unexpectedText'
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
      state = 56;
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
      state = 58;
      timeTag();
      state = 65;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 60;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 59;
            match(TOKEN_SPACE);
          }

          state = 62;
          timeTag();
        }
        state = 67;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      }
      state = 72;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 3, context)) {
      case 1:
        state = 69;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 68;
          match(TOKEN_SPACE);
        }

        state = 71;
        singer();
        break;
      }
      state = 77;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 74;
          lyrics();
        }
        state = 79;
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
      state = 80;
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
      state = 82;
      lines();
      state = 83;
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
      state = 88;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 85;
        match(TOKEN_NEWLINE);
        state = 90;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 105;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 92;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 91;
            match(TOKEN_SPACE);
          }

          state = 94;
          idLine();
          state = 96;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 95;
            match(TOKEN_SPACE);
          }

          state = 99;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 98;
            match(TOKEN_NEWLINE);
            state = 101;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 107;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 9, context);
      }
      state = 115;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 109;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 108;
          match(TOKEN_SPACE);
        }

        state = 111;
        idLine();
        state = 113;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 112;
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
      state = 117;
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
      state = 121;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 13, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 119;
        lineLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 120;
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
      state = 123;
      timeTag();
      state = 125;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 14, context)) {
      case 1:
        state = 124;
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
      state = 127;
      match(TOKEN_TAG_OPEN);
      state = 128;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 129;
      match(TOKEN_COLON);
      state = 130;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 131;
      match(TOKEN_DOT);
      state = 132;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 133;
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
      state = 135;
      number();
      state = 136;
      match(TOKEN_COLON);
      state = 137;
      number();
      state = 138;
      match(TOKEN_DOT);
      state = 139;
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
      state = 141;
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
      state = 143;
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
      state = 157;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 17, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 145;
        extraClosingBracket();
        state = 149;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
          state = 146;
          lyrics();
          state = 151;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 153;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        do {
          state = 152;
          lyrics();
          state = 155;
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
      state = 161;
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
        state = 159;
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
        state = 160;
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
      state = 169;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 20, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 164;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
            state = 163;
            line();
          }

          state = 166;
          match(TOKEN_NEWLINE);
        }
        state = 171;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 20, context);
      }
      state = 173;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
        state = 172;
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
      state = 195;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 175;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 177;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 22, context)) {
        case 1:
          state = 176;
          match(TOKEN_SPACE);
          break;
        }
        state = 179;
        entry();
        state = 189;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 181;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 180;
              match(TOKEN_SPACE);
            }

            state = 185;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 24, context)) {
            case 1:
              state = 183;
              mergedLine();
              break;
            case 2:
              state = 184;
              brokenTag();
              break;
            }
          }
          state = 191;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 25, context);
        }
        state = 193;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 192;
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
      state = 201;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 28, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 197;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 198;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 199;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 200;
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
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 203;
      match(TOKEN_TAG_OPEN);
      state = 204;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 205;
      match(TOKEN_COLON);
      state = 206;
      idValue();
      state = 207;
      match(TOKEN_TAG_CLOSE);
      state = 209;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_TAG_CLOSE) {
        state = 208;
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
    enterRule(_localctx, 36, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 216;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 31, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 214;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 30, context)) {
          case 1:
            state = 211;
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
            state = 212;
            annotation();
            break;
          case 3:
            state = 213;
            numericAnnotation();
            break;
          }
        }
        state = 218;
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
      state = 219;
      match(TOKEN_TAG_OPEN);
      state = 220;
      number();
      state = 221;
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
      state = 223;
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
      state = 225;
      match(TOKEN_TAG_OPEN);
      state = 226;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 230;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 7958) != 0)) {
        state = 227;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 232) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 232;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 233;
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
      state = 237;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 33, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 235;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 236;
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
      state = 240;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 239;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 242;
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
      state = 246;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 35, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 244;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 245;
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
      state = 248;
      match(TOKEN_TAG_OPEN);
      state = 252;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 249;
        match(TOKEN_ID_KEY);
        state = 250;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 251;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 254;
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
      state = 256;
      match(TOKEN_TAG_OPEN);
      state = 260;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 37, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 257;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 262;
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
      state = 264;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 263;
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
        state = 266;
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

  static const List<int> _serializedATN = [
      4,1,12,269,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,1,0,1,0,1,1,1,1,3,1,61,8,1,1,1,5,1,64,8,1,10,1,12,1,67,9,1,1,1,
      3,1,70,8,1,1,1,3,1,73,8,1,1,1,5,1,76,8,1,10,1,12,1,79,9,1,1,2,1,2,
      1,3,1,3,1,3,1,4,5,4,87,8,4,10,4,12,4,90,9,4,1,4,3,4,93,8,4,1,4,1,4,
      3,4,97,8,4,1,4,4,4,100,8,4,11,4,12,4,101,5,4,104,8,4,10,4,12,4,107,
      9,4,1,4,3,4,110,8,4,1,4,1,4,3,4,114,8,4,3,4,116,8,4,1,5,1,5,1,6,1,
      6,3,6,122,8,6,1,7,1,7,3,7,126,8,7,1,8,1,8,1,8,1,8,1,8,1,8,1,8,1,8,
      1,9,1,9,1,9,1,9,1,9,1,9,1,10,1,10,1,11,1,11,1,12,1,12,5,12,148,8,12,
      10,12,12,12,151,9,12,1,12,4,12,154,8,12,11,12,12,12,155,3,12,158,8,
      12,1,13,1,13,3,13,162,8,13,1,14,3,14,165,8,14,1,14,5,14,168,8,14,10,
      14,12,14,171,9,14,1,14,3,14,174,8,14,1,15,1,15,3,15,178,8,15,1,15,
      1,15,3,15,182,8,15,1,15,1,15,3,15,186,8,15,5,15,188,8,15,10,15,12,
      15,191,9,15,1,15,3,15,194,8,15,3,15,196,8,15,1,16,1,16,1,16,1,16,3,
      16,202,8,16,1,17,1,17,1,17,1,17,1,17,1,17,3,17,210,8,17,1,18,1,18,
      1,18,5,18,215,8,18,10,18,12,18,218,9,18,1,19,1,19,1,19,1,19,1,20,1,
      20,1,21,1,21,1,21,5,21,229,8,21,10,21,12,21,232,9,21,1,21,1,21,1,22,
      1,22,3,22,238,8,22,1,23,4,23,241,8,23,11,23,12,23,242,1,24,1,24,3,
      24,247,8,24,1,25,1,25,1,25,1,25,3,25,253,8,25,1,25,1,25,1,26,1,26,
      5,26,259,8,26,10,26,12,26,262,9,26,1,27,4,27,265,8,27,11,27,12,27,
      266,1,27,0,0,28,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,
      38,40,42,44,46,48,50,52,54,0,5,1,0,9,10,2,0,3,3,5,5,2,0,3,3,5,6,1,
      0,11,12,2,0,3,3,5,7,282,0,56,1,0,0,0,2,58,1,0,0,0,4,80,1,0,0,0,6,82,
      1,0,0,0,8,88,1,0,0,0,10,117,1,0,0,0,12,121,1,0,0,0,14,123,1,0,0,0,
      16,127,1,0,0,0,18,135,1,0,0,0,20,141,1,0,0,0,22,143,1,0,0,0,24,157,
      1,0,0,0,26,161,1,0,0,0,28,169,1,0,0,0,30,195,1,0,0,0,32,201,1,0,0,
      0,34,203,1,0,0,0,36,216,1,0,0,0,38,219,1,0,0,0,40,223,1,0,0,0,42,225,
      1,0,0,0,44,237,1,0,0,0,46,240,1,0,0,0,48,246,1,0,0,0,50,248,1,0,0,
      0,52,256,1,0,0,0,54,264,1,0,0,0,56,57,3,6,3,0,57,1,1,0,0,0,58,65,3,
      16,8,0,59,61,5,4,0,0,60,59,1,0,0,0,60,61,1,0,0,0,61,62,1,0,0,0,62,
      64,3,16,8,0,63,60,1,0,0,0,64,67,1,0,0,0,65,63,1,0,0,0,65,66,1,0,0,
      0,66,72,1,0,0,0,67,65,1,0,0,0,68,70,5,4,0,0,69,68,1,0,0,0,69,70,1,
      0,0,0,70,71,1,0,0,0,71,73,3,4,2,0,72,69,1,0,0,0,72,73,1,0,0,0,73,77,
      1,0,0,0,74,76,3,26,13,0,75,74,1,0,0,0,76,79,1,0,0,0,77,75,1,0,0,0,
      77,78,1,0,0,0,78,3,1,0,0,0,79,77,1,0,0,0,80,81,5,1,0,0,81,5,1,0,0,
      0,82,83,3,28,14,0,83,84,5,0,0,1,84,7,1,0,0,0,85,87,5,3,0,0,86,85,1,
      0,0,0,87,90,1,0,0,0,88,86,1,0,0,0,88,89,1,0,0,0,89,105,1,0,0,0,90,
      88,1,0,0,0,91,93,5,4,0,0,92,91,1,0,0,0,92,93,1,0,0,0,93,94,1,0,0,0,
      94,96,3,34,17,0,95,97,5,4,0,0,96,95,1,0,0,0,96,97,1,0,0,0,97,99,1,
      0,0,0,98,100,5,3,0,0,99,98,1,0,0,0,100,101,1,0,0,0,101,99,1,0,0,0,
      101,102,1,0,0,0,102,104,1,0,0,0,103,92,1,0,0,0,104,107,1,0,0,0,105,
      103,1,0,0,0,105,106,1,0,0,0,106,115,1,0,0,0,107,105,1,0,0,0,108,110,
      5,4,0,0,109,108,1,0,0,0,109,110,1,0,0,0,110,111,1,0,0,0,111,113,3,
      34,17,0,112,114,5,4,0,0,113,112,1,0,0,0,113,114,1,0,0,0,114,116,1,
      0,0,0,115,109,1,0,0,0,115,116,1,0,0,0,116,9,1,0,0,0,117,118,3,28,14,
      0,118,11,1,0,0,0,119,122,3,2,1,0,120,122,3,14,7,0,121,119,1,0,0,0,
      121,120,1,0,0,0,122,13,1,0,0,0,123,125,3,16,8,0,124,126,5,4,0,0,125,
      124,1,0,0,0,125,126,1,0,0,0,126,15,1,0,0,0,127,128,5,5,0,0,128,129,
      7,0,0,0,129,130,5,7,0,0,130,131,7,0,0,0,131,132,5,8,0,0,132,133,7,
      0,0,0,133,134,5,6,0,0,134,17,1,0,0,0,135,136,3,40,20,0,136,137,5,7,
      0,0,137,138,3,40,20,0,138,139,5,8,0,0,139,140,3,40,20,0,140,19,1,0,
      0,0,141,142,3,24,12,0,142,21,1,0,0,0,143,144,3,24,12,0,144,23,1,0,
      0,0,145,149,3,46,23,0,146,148,3,26,13,0,147,146,1,0,0,0,148,151,1,
      0,0,0,149,147,1,0,0,0,149,150,1,0,0,0,150,158,1,0,0,0,151,149,1,0,
      0,0,152,154,3,26,13,0,153,152,1,0,0,0,154,155,1,0,0,0,155,153,1,0,
      0,0,155,156,1,0,0,0,156,158,1,0,0,0,157,145,1,0,0,0,157,153,1,0,0,
      0,158,25,1,0,0,0,159,162,8,1,0,0,160,162,3,42,21,0,161,159,1,0,0,0,
      161,160,1,0,0,0,162,27,1,0,0,0,163,165,3,30,15,0,164,163,1,0,0,0,164,
      165,1,0,0,0,165,166,1,0,0,0,166,168,5,3,0,0,167,164,1,0,0,0,168,171,
      1,0,0,0,169,167,1,0,0,0,169,170,1,0,0,0,170,173,1,0,0,0,171,169,1,
      0,0,0,172,174,3,30,15,0,173,172,1,0,0,0,173,174,1,0,0,0,174,29,1,0,
      0,0,175,196,5,4,0,0,176,178,5,4,0,0,177,176,1,0,0,0,177,178,1,0,0,
      0,178,179,1,0,0,0,179,189,3,32,16,0,180,182,5,4,0,0,181,180,1,0,0,
      0,181,182,1,0,0,0,182,185,1,0,0,0,183,186,3,44,22,0,184,186,3,48,24,
      0,185,183,1,0,0,0,185,184,1,0,0,0,186,188,1,0,0,0,187,181,1,0,0,0,
      188,191,1,0,0,0,189,187,1,0,0,0,189,190,1,0,0,0,190,193,1,0,0,0,191,
      189,1,0,0,0,192,194,5,4,0,0,193,192,1,0,0,0,193,194,1,0,0,0,194,196,
      1,0,0,0,195,175,1,0,0,0,195,177,1,0,0,0,196,31,1,0,0,0,197,202,3,34,
      17,0,198,202,3,12,6,0,199,202,3,48,24,0,200,202,3,54,27,0,201,197,
      1,0,0,0,201,198,1,0,0,0,201,199,1,0,0,0,201,200,1,0,0,0,202,33,1,0,
      0,0,203,204,5,5,0,0,204,205,5,11,0,0,205,206,5,7,0,0,206,207,3,36,
      18,0,207,209,5,6,0,0,208,210,3,46,23,0,209,208,1,0,0,0,209,210,1,0,
      0,0,210,35,1,0,0,0,211,215,8,2,0,0,212,215,3,42,21,0,213,215,3,38,
      19,0,214,211,1,0,0,0,214,212,1,0,0,0,214,213,1,0,0,0,215,218,1,0,0,
      0,216,214,1,0,0,0,216,217,1,0,0,0,217,37,1,0,0,0,218,216,1,0,0,0,219,
      220,5,5,0,0,220,221,3,40,20,0,221,222,5,6,0,0,222,39,1,0,0,0,223,224,
      7,0,0,0,224,41,1,0,0,0,225,226,5,5,0,0,226,230,7,3,0,0,227,229,8,4,
      0,0,228,227,1,0,0,0,229,232,1,0,0,0,230,228,1,0,0,0,230,231,1,0,0,
      0,231,233,1,0,0,0,232,230,1,0,0,0,233,234,5,6,0,0,234,43,1,0,0,0,235,
      238,3,34,17,0,236,238,3,12,6,0,237,235,1,0,0,0,237,236,1,0,0,0,238,
      45,1,0,0,0,239,241,5,6,0,0,240,239,1,0,0,0,241,242,1,0,0,0,242,240,
      1,0,0,0,242,243,1,0,0,0,243,47,1,0,0,0,244,247,3,50,25,0,245,247,3,
      52,26,0,246,244,1,0,0,0,246,245,1,0,0,0,247,49,1,0,0,0,248,252,5,5,
      0,0,249,250,5,11,0,0,250,253,5,7,0,0,251,253,3,18,9,0,252,249,1,0,
      0,0,252,251,1,0,0,0,253,254,1,0,0,0,254,255,3,36,18,0,255,51,1,0,0,
      0,256,260,5,5,0,0,257,259,8,1,0,0,258,257,1,0,0,0,259,262,1,0,0,0,
      260,258,1,0,0,0,260,261,1,0,0,0,261,53,1,0,0,0,262,260,1,0,0,0,263,
      265,8,1,0,0,264,263,1,0,0,0,265,266,1,0,0,0,266,264,1,0,0,0,266,267,
      1,0,0,0,267,55,1,0,0,0,39,60,65,69,72,77,88,92,96,101,105,109,113,
      115,121,125,149,155,157,161,164,169,173,177,181,185,189,193,195,201,
      209,214,216,230,237,242,246,252,260,266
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
