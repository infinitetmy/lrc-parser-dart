// Generated from grammars/lrc/LRCNormalParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'LRCNormalParserVisitor.dart';
import 'LRCNormalParserBaseVisitor.dart';
const int RULE_lrcFile = 0, RULE_idSection = 1, RULE_timeSection = 2, RULE_timedLine = 3,
          RULE_emptyContentTimeLine = 4, RULE_lineLevelTimeLine = 5, RULE_timeTag = 6,
          RULE_clockFields = 7, RULE_lyrics1 = 8, RULE_lyrics2 = 9, RULE_lineText = 10,
          RULE_lyrics = 11, RULE_lines = 12, RULE_line = 13, RULE_entry = 14,
          RULE_idLine = 15, RULE_idValue = 16, RULE_numericAnnotation = 17,
          RULE_number = 18, RULE_annotation = 19, RULE_mergedLine = 20,
          RULE_extraClosingBracket = 21, RULE_brokenTag = 22, RULE_missingClosingBracket = 23,
          RULE_incompleteTag = 24, RULE_unexpectedText = 25, RULE_document = 26,
          RULE_metadataDocument = 27, RULE_lyricsDocument = 28, RULE_skippedClock = 29,
          RULE_skippedId = 30;
class LRCNormalParser extends Parser {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);
  static const int TOKEN_EOF = IntStream.EOF;

  static final List<DFA> _decisionToDFA = List.generate(
      _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int TOKEN_BOM = 1, TOKEN_NEWLINE = 2, TOKEN_SPACE = 3, TOKEN_TAG_OPEN = 4,
                   TOKEN_TAG_CLOSE = 5, TOKEN_COLON = 6, TOKEN_DOT = 7,
                   TOKEN_DIGIT = 8, TOKEN_TIME_NUM = 9, TOKEN_ID_KEY = 10,
                   TOKEN_LYRICS_TEXT = 11;

  @override
  final List<String> ruleNames = [
    'lrcFile', 'idSection', 'timeSection', 'timedLine', 'emptyContentTimeLine',
    'lineLevelTimeLine', 'timeTag', 'clockFields', 'lyrics1', 'lyrics2',
    'lineText', 'lyrics', 'lines', 'line', 'entry', 'idLine', 'idValue',
    'numericAnnotation', 'number', 'annotation', 'mergedLine', 'extraClosingBracket',
    'brokenTag', 'missingClosingBracket', 'incompleteTag', 'unexpectedText',
    'document', 'metadataDocument', 'lyricsDocument', 'skippedClock', 'skippedId'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "'\\uFEFF'", null, null, "'['", "']'", "':'", "'.'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "BOM", "NEWLINE", "SPACE", "TAG_OPEN", "TAG_CLOSE", "COLON",
      "DOT", "DIGIT", "TIME_NUM", "ID_KEY", "LYRICS_TEXT"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }

  @override
  String get grammarFileName => 'LRCNormalParser.g4';

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  ATN getATN() {
   return _ATN;
  }

  LRCNormalParser(TokenStream input) : super(input) {
    interpreter = ParserATNSimulator(this, _ATN, _decisionToDFA, _sharedContextCache);
  }

  LrcFileContext lrcFile() {
    dynamic _localctx = LrcFileContext(context, state);
    enterRule(_localctx, 0, RULE_lrcFile);
    try {
      enterOuterAlt(_localctx, 1);
      state = 62;
      lines();
      state = 63;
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
    enterRule(_localctx, 2, RULE_idSection);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 68;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 65;
        match(TOKEN_NEWLINE);
        state = 70;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 85;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 72;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 71;
            match(TOKEN_SPACE);
          }

          state = 74;
          idLine();
          state = 76;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 75;
            match(TOKEN_SPACE);
          }

          state = 79;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 78;
            match(TOKEN_NEWLINE);
            state = 81;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 87;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
      }
      state = 95;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 89;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 88;
          match(TOKEN_SPACE);
        }

        state = 91;
        idLine();
        state = 93;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 92;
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
    enterRule(_localctx, 4, RULE_timeSection);
    try {
      enterOuterAlt(_localctx, 1);
      state = 97;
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
    enterRule(_localctx, 6, RULE_timedLine);
    try {
      state = 101;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 8, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 99;
        lineLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 100;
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
    enterRule(_localctx, 8, RULE_emptyContentTimeLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 103;
      timeTag();
      state = 105;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 9, context)) {
      case 1:
        state = 104;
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
    enterRule(_localctx, 10, RULE_lineLevelTimeLine);
    int _la;
    try {
      int _alt;
      state = 122;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 13, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 107;
        timeTag();
        state = 112;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 109;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 108;
              match(TOKEN_SPACE);
            }

            state = 111;
            timeTag();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 114;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
        state = 117;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 12, context)) {
        case 1:
          state = 116;
          lyrics2();
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 119;
        timeTag();
        state = 120;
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
    enterRule(_localctx, 12, RULE_timeTag);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 124;
      match(TOKEN_TAG_OPEN);
      state = 125;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 126;
      match(TOKEN_COLON);
      state = 127;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 128;
      match(TOKEN_DOT);
      state = 129;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 130;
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
    enterRule(_localctx, 14, RULE_clockFields);
    try {
      enterOuterAlt(_localctx, 1);
      state = 132;
      number();
      state = 133;
      match(TOKEN_COLON);
      state = 134;
      number();
      state = 135;
      match(TOKEN_DOT);
      state = 136;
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
    enterRule(_localctx, 16, RULE_lyrics1);
    try {
      enterOuterAlt(_localctx, 1);
      state = 138;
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
    enterRule(_localctx, 18, RULE_lyrics2);
    try {
      enterOuterAlt(_localctx, 1);
      state = 140;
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
    enterRule(_localctx, 20, RULE_lineText);
    try {
      int _alt;
      state = 154;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 16, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 142;
        extraClosingBracket();
        state = 146;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 14, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 143;
            lyrics();
          }
          state = 148;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 14, context);
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 150;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 149;
            lyrics();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 152;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 15, context);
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

  LyricsContext lyrics() {
    dynamic _localctx = LyricsContext(context, state);
    enterRule(_localctx, 22, RULE_lyrics);
    int _la;
    try {
      state = 158;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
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
        state = 156;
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
        state = 157;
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
    enterRule(_localctx, 24, RULE_lines);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 166;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 19, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 161;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4090) != 0)) {
            state = 160;
            line();
          }

          state = 163;
          match(TOKEN_NEWLINE);
        }
        state = 168;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 19, context);
      }
      state = 170;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4090) != 0)) {
        state = 169;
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
    enterRule(_localctx, 26, RULE_line);
    int _la;
    try {
      int _alt;
      state = 192;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 26, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 172;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 174;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 21, context)) {
        case 1:
          state = 173;
          match(TOKEN_SPACE);
          break;
        }
        state = 176;
        entry();
        state = 186;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 24, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 178;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 177;
              match(TOKEN_SPACE);
            }

            state = 182;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 23, context)) {
            case 1:
              state = 180;
              mergedLine();
              break;
            case 2:
              state = 181;
              brokenTag();
              break;
            }
          }
          state = 188;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 24, context);
        }
        state = 190;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 189;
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
    enterRule(_localctx, 28, RULE_entry);
    try {
      state = 198;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 194;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 195;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 196;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 197;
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
    enterRule(_localctx, 30, RULE_idLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 200;
      match(TOKEN_TAG_OPEN);
      state = 201;
      _localctx.key = match(TOKEN_ID_KEY);
      state = 202;
      match(TOKEN_COLON);
      state = 203;
      idValue();
      state = 204;
      match(TOKEN_TAG_CLOSE);
      state = 206;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 28, context)) {
      case 1:
        state = 205;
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
    enterRule(_localctx, 32, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 213;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 30, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 211;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 29, context)) {
          case 1:
            state = 208;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 52) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 209;
            annotation();
            break;
          case 3:
            state = 210;
            numericAnnotation();
            break;
          }
        }
        state = 215;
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

  NumericAnnotationContext numericAnnotation() {
    dynamic _localctx = NumericAnnotationContext(context, state);
    enterRule(_localctx, 34, RULE_numericAnnotation);
    try {
      enterOuterAlt(_localctx, 1);
      state = 216;
      match(TOKEN_TAG_OPEN);
      state = 217;
      number();
      state = 218;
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
    enterRule(_localctx, 36, RULE_number);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 220;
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
    enterRule(_localctx, 38, RULE_annotation);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 222;
      match(TOKEN_TAG_OPEN);
      state = 223;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 227;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 3978) != 0)) {
        state = 224;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 116) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 229;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 230;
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
    enterRule(_localctx, 40, RULE_mergedLine);
    try {
      state = 234;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 32, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 232;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 233;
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
    enterRule(_localctx, 42, RULE_extraClosingBracket);
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 237;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 236;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 239;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 33, context);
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
    enterRule(_localctx, 44, RULE_brokenTag);
    try {
      state = 243;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 34, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 241;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 242;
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
    enterRule(_localctx, 46, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 245;
      match(TOKEN_TAG_OPEN);
      state = 249;
      errorHandler.sync(this);
      switch (tokenStream.LA(1)!) {
      case TOKEN_ID_KEY:
        state = 246;
        match(TOKEN_ID_KEY);
        state = 247;
        match(TOKEN_COLON);
        break;
      case TOKEN_DIGIT:
      case TOKEN_TIME_NUM:
        state = 248;
        clockFields();
        break;
      default:
        throw NoViableAltException(this);
      }
      state = 251;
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
    enterRule(_localctx, 48, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 253;
      match(TOKEN_TAG_OPEN);
      state = 257;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 36, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 254;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 259;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 36, context);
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
    enterRule(_localctx, 50, RULE_unexpectedText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 261;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 260;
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
        state = 263;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 37, context);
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
    enterRule(_localctx, 52, RULE_document);
    try {
      enterOuterAlt(_localctx, 1);
      state = 265;
      lines();
      state = 266;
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
    enterRule(_localctx, 54, RULE_metadataDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 274;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4094) != 0)) {
        state = 272;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 38, context)) {
        case 1:
          state = 268;
          idLine();
          break;
        case 2:
          state = 269;
          skippedClock();
          break;
        case 3:
          state = 270;
          brokenTag();
          break;
        case 4:
          state = 271;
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
        state = 276;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 277;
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
    enterRule(_localctx, 56, RULE_lyricsDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 285;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4094) != 0)) {
        state = 283;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 40, context)) {
        case 1:
          state = 279;
          timedLine();
          break;
        case 2:
          state = 280;
          skippedId();
          break;
        case 3:
          state = 281;
          brokenTag();
          break;
        case 4:
          state = 282;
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
        state = 287;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 288;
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
    enterRule(_localctx, 58, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 290;
      match(TOKEN_TAG_OPEN);
      state = 291;
      number();
      state = 295;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 42, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 292;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 297;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 42, context);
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
    enterRule(_localctx, 60, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 298;
      match(TOKEN_TAG_OPEN);
      state = 299;
      match(TOKEN_ID_KEY);
      state = 300;
      match(TOKEN_COLON);
      state = 306;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 44, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 304;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 43, context)) {
          case 1:
            state = 301;
            _la = tokenStream.LA(1)!;
            if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 52) != 0))) {
            errorHandler.recoverInline(this);
            } else {
              if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
              errorHandler.reportMatch(this);
              consume();
            }
            break;
          case 2:
            state = 302;
            annotation();
            break;
          case 3:
            state = 303;
            numericAnnotation();
            break;
          }
        }
        state = 308;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 44, context);
      }
      state = 312;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 45, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 309;
          match(TOKEN_TAG_CLOSE);
        }
        state = 314;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 45, context);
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
      4,1,11,316,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,2,30,7,30,1,0,1,0,1,0,1,1,5,1,67,8,1,10,1,12,
      1,70,9,1,1,1,3,1,73,8,1,1,1,1,1,3,1,77,8,1,1,1,4,1,80,8,1,11,1,12,
      1,81,5,1,84,8,1,10,1,12,1,87,9,1,1,1,3,1,90,8,1,1,1,1,1,3,1,94,8,1,
      3,1,96,8,1,1,2,1,2,1,3,1,3,3,3,102,8,3,1,4,1,4,3,4,106,8,4,1,5,1,5,
      3,5,110,8,5,1,5,4,5,113,8,5,11,5,12,5,114,1,5,3,5,118,8,5,1,5,1,5,
      1,5,3,5,123,8,5,1,6,1,6,1,6,1,6,1,6,1,6,1,6,1,6,1,7,1,7,1,7,1,7,1,
      7,1,7,1,8,1,8,1,9,1,9,1,10,1,10,5,10,145,8,10,10,10,12,10,148,9,10,
      1,10,4,10,151,8,10,11,10,12,10,152,3,10,155,8,10,1,11,1,11,3,11,159,
      8,11,1,12,3,12,162,8,12,1,12,5,12,165,8,12,10,12,12,12,168,9,12,1,
      12,3,12,171,8,12,1,13,1,13,3,13,175,8,13,1,13,1,13,3,13,179,8,13,1,
      13,1,13,3,13,183,8,13,5,13,185,8,13,10,13,12,13,188,9,13,1,13,3,13,
      191,8,13,3,13,193,8,13,1,14,1,14,1,14,1,14,3,14,199,8,14,1,15,1,15,
      1,15,1,15,1,15,1,15,3,15,207,8,15,1,16,1,16,1,16,5,16,212,8,16,10,
      16,12,16,215,9,16,1,17,1,17,1,17,1,17,1,18,1,18,1,19,1,19,1,19,5,19,
      226,8,19,10,19,12,19,229,9,19,1,19,1,19,1,20,1,20,3,20,235,8,20,1,
      21,4,21,238,8,21,11,21,12,21,239,1,22,1,22,3,22,244,8,22,1,23,1,23,
      1,23,1,23,3,23,250,8,23,1,23,1,23,1,24,1,24,5,24,256,8,24,10,24,12,
      24,259,9,24,1,25,4,25,262,8,25,11,25,12,25,263,1,26,1,26,1,26,1,27,
      1,27,1,27,1,27,5,27,273,8,27,10,27,12,27,276,9,27,1,27,1,27,1,28,1,
      28,1,28,1,28,5,28,284,8,28,10,28,12,28,287,9,28,1,28,1,28,1,29,1,29,
      1,29,5,29,294,8,29,10,29,12,29,297,9,29,1,30,1,30,1,30,1,30,1,30,1,
      30,5,30,305,8,30,10,30,12,30,308,9,30,1,30,5,30,311,8,30,10,30,12,
      30,314,9,30,1,30,0,0,31,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,
      32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,0,6,1,0,8,9,2,0,2,2,4,
      4,2,0,2,2,4,5,1,0,10,11,2,0,2,2,4,6,1,0,4,4,338,0,62,1,0,0,0,2,68,
      1,0,0,0,4,97,1,0,0,0,6,101,1,0,0,0,8,103,1,0,0,0,10,122,1,0,0,0,12,
      124,1,0,0,0,14,132,1,0,0,0,16,138,1,0,0,0,18,140,1,0,0,0,20,154,1,
      0,0,0,22,158,1,0,0,0,24,166,1,0,0,0,26,192,1,0,0,0,28,198,1,0,0,0,
      30,200,1,0,0,0,32,213,1,0,0,0,34,216,1,0,0,0,36,220,1,0,0,0,38,222,
      1,0,0,0,40,234,1,0,0,0,42,237,1,0,0,0,44,243,1,0,0,0,46,245,1,0,0,
      0,48,253,1,0,0,0,50,261,1,0,0,0,52,265,1,0,0,0,54,274,1,0,0,0,56,285,
      1,0,0,0,58,290,1,0,0,0,60,298,1,0,0,0,62,63,3,24,12,0,63,64,5,0,0,
      1,64,1,1,0,0,0,65,67,5,2,0,0,66,65,1,0,0,0,67,70,1,0,0,0,68,66,1,0,
      0,0,68,69,1,0,0,0,69,85,1,0,0,0,70,68,1,0,0,0,71,73,5,3,0,0,72,71,
      1,0,0,0,72,73,1,0,0,0,73,74,1,0,0,0,74,76,3,30,15,0,75,77,5,3,0,0,
      76,75,1,0,0,0,76,77,1,0,0,0,77,79,1,0,0,0,78,80,5,2,0,0,79,78,1,0,
      0,0,80,81,1,0,0,0,81,79,1,0,0,0,81,82,1,0,0,0,82,84,1,0,0,0,83,72,
      1,0,0,0,84,87,1,0,0,0,85,83,1,0,0,0,85,86,1,0,0,0,86,95,1,0,0,0,87,
      85,1,0,0,0,88,90,5,3,0,0,89,88,1,0,0,0,89,90,1,0,0,0,90,91,1,0,0,0,
      91,93,3,30,15,0,92,94,5,3,0,0,93,92,1,0,0,0,93,94,1,0,0,0,94,96,1,
      0,0,0,95,89,1,0,0,0,95,96,1,0,0,0,96,3,1,0,0,0,97,98,3,24,12,0,98,
      5,1,0,0,0,99,102,3,10,5,0,100,102,3,8,4,0,101,99,1,0,0,0,101,100,1,
      0,0,0,102,7,1,0,0,0,103,105,3,12,6,0,104,106,5,3,0,0,105,104,1,0,0,
      0,105,106,1,0,0,0,106,9,1,0,0,0,107,112,3,12,6,0,108,110,5,3,0,0,109,
      108,1,0,0,0,109,110,1,0,0,0,110,111,1,0,0,0,111,113,3,12,6,0,112,109,
      1,0,0,0,113,114,1,0,0,0,114,112,1,0,0,0,114,115,1,0,0,0,115,117,1,
      0,0,0,116,118,3,18,9,0,117,116,1,0,0,0,117,118,1,0,0,0,118,123,1,0,
      0,0,119,120,3,12,6,0,120,121,3,16,8,0,121,123,1,0,0,0,122,107,1,0,
      0,0,122,119,1,0,0,0,123,11,1,0,0,0,124,125,5,4,0,0,125,126,7,0,0,0,
      126,127,5,6,0,0,127,128,7,0,0,0,128,129,5,7,0,0,129,130,7,0,0,0,130,
      131,5,5,0,0,131,13,1,0,0,0,132,133,3,36,18,0,133,134,5,6,0,0,134,135,
      3,36,18,0,135,136,5,7,0,0,136,137,3,36,18,0,137,15,1,0,0,0,138,139,
      3,20,10,0,139,17,1,0,0,0,140,141,3,20,10,0,141,19,1,0,0,0,142,146,
      3,42,21,0,143,145,3,22,11,0,144,143,1,0,0,0,145,148,1,0,0,0,146,144,
      1,0,0,0,146,147,1,0,0,0,147,155,1,0,0,0,148,146,1,0,0,0,149,151,3,
      22,11,0,150,149,1,0,0,0,151,152,1,0,0,0,152,150,1,0,0,0,152,153,1,
      0,0,0,153,155,1,0,0,0,154,142,1,0,0,0,154,150,1,0,0,0,155,21,1,0,0,
      0,156,159,8,1,0,0,157,159,3,38,19,0,158,156,1,0,0,0,158,157,1,0,0,
      0,159,23,1,0,0,0,160,162,3,26,13,0,161,160,1,0,0,0,161,162,1,0,0,0,
      162,163,1,0,0,0,163,165,5,2,0,0,164,161,1,0,0,0,165,168,1,0,0,0,166,
      164,1,0,0,0,166,167,1,0,0,0,167,170,1,0,0,0,168,166,1,0,0,0,169,171,
      3,26,13,0,170,169,1,0,0,0,170,171,1,0,0,0,171,25,1,0,0,0,172,193,5,
      3,0,0,173,175,5,3,0,0,174,173,1,0,0,0,174,175,1,0,0,0,175,176,1,0,
      0,0,176,186,3,28,14,0,177,179,5,3,0,0,178,177,1,0,0,0,178,179,1,0,
      0,0,179,182,1,0,0,0,180,183,3,40,20,0,181,183,3,44,22,0,182,180,1,
      0,0,0,182,181,1,0,0,0,183,185,1,0,0,0,184,178,1,0,0,0,185,188,1,0,
      0,0,186,184,1,0,0,0,186,187,1,0,0,0,187,190,1,0,0,0,188,186,1,0,0,
      0,189,191,5,3,0,0,190,189,1,0,0,0,190,191,1,0,0,0,191,193,1,0,0,0,
      192,172,1,0,0,0,192,174,1,0,0,0,193,27,1,0,0,0,194,199,3,30,15,0,195,
      199,3,6,3,0,196,199,3,44,22,0,197,199,3,50,25,0,198,194,1,0,0,0,198,
      195,1,0,0,0,198,196,1,0,0,0,198,197,1,0,0,0,199,29,1,0,0,0,200,201,
      5,4,0,0,201,202,5,10,0,0,202,203,5,6,0,0,203,204,3,32,16,0,204,206,
      5,5,0,0,205,207,3,42,21,0,206,205,1,0,0,0,206,207,1,0,0,0,207,31,1,
      0,0,0,208,212,8,2,0,0,209,212,3,38,19,0,210,212,3,34,17,0,211,208,
      1,0,0,0,211,209,1,0,0,0,211,210,1,0,0,0,212,215,1,0,0,0,213,211,1,
      0,0,0,213,214,1,0,0,0,214,33,1,0,0,0,215,213,1,0,0,0,216,217,5,4,0,
      0,217,218,3,36,18,0,218,219,5,5,0,0,219,35,1,0,0,0,220,221,7,0,0,0,
      221,37,1,0,0,0,222,223,5,4,0,0,223,227,7,3,0,0,224,226,8,4,0,0,225,
      224,1,0,0,0,226,229,1,0,0,0,227,225,1,0,0,0,227,228,1,0,0,0,228,230,
      1,0,0,0,229,227,1,0,0,0,230,231,5,5,0,0,231,39,1,0,0,0,232,235,3,30,
      15,0,233,235,3,6,3,0,234,232,1,0,0,0,234,233,1,0,0,0,235,41,1,0,0,
      0,236,238,5,5,0,0,237,236,1,0,0,0,238,239,1,0,0,0,239,237,1,0,0,0,
      239,240,1,0,0,0,240,43,1,0,0,0,241,244,3,46,23,0,242,244,3,48,24,0,
      243,241,1,0,0,0,243,242,1,0,0,0,244,45,1,0,0,0,245,249,5,4,0,0,246,
      247,5,10,0,0,247,250,5,6,0,0,248,250,3,14,7,0,249,246,1,0,0,0,249,
      248,1,0,0,0,250,251,1,0,0,0,251,252,3,32,16,0,252,47,1,0,0,0,253,257,
      5,4,0,0,254,256,8,1,0,0,255,254,1,0,0,0,256,259,1,0,0,0,257,255,1,
      0,0,0,257,258,1,0,0,0,258,49,1,0,0,0,259,257,1,0,0,0,260,262,8,1,0,
      0,261,260,1,0,0,0,262,263,1,0,0,0,263,261,1,0,0,0,263,264,1,0,0,0,
      264,51,1,0,0,0,265,266,3,24,12,0,266,267,5,0,0,1,267,53,1,0,0,0,268,
      273,3,30,15,0,269,273,3,58,29,0,270,273,3,44,22,0,271,273,8,5,0,0,
      272,268,1,0,0,0,272,269,1,0,0,0,272,270,1,0,0,0,272,271,1,0,0,0,273,
      276,1,0,0,0,274,272,1,0,0,0,274,275,1,0,0,0,275,277,1,0,0,0,276,274,
      1,0,0,0,277,278,5,0,0,1,278,55,1,0,0,0,279,284,3,6,3,0,280,284,3,60,
      30,0,281,284,3,44,22,0,282,284,8,5,0,0,283,279,1,0,0,0,283,280,1,0,
      0,0,283,281,1,0,0,0,283,282,1,0,0,0,284,287,1,0,0,0,285,283,1,0,0,
      0,285,286,1,0,0,0,286,288,1,0,0,0,287,285,1,0,0,0,288,289,5,0,0,1,
      289,57,1,0,0,0,290,291,5,4,0,0,291,295,3,36,18,0,292,294,8,1,0,0,293,
      292,1,0,0,0,294,297,1,0,0,0,295,293,1,0,0,0,295,296,1,0,0,0,296,59,
      1,0,0,0,297,295,1,0,0,0,298,299,5,4,0,0,299,300,5,10,0,0,300,306,5,
      6,0,0,301,305,8,2,0,0,302,305,3,38,19,0,303,305,3,34,17,0,304,301,
      1,0,0,0,304,302,1,0,0,0,304,303,1,0,0,0,305,308,1,0,0,0,306,304,1,
      0,0,0,306,307,1,0,0,0,307,312,1,0,0,0,308,306,1,0,0,0,309,311,5,5,
      0,0,310,309,1,0,0,0,311,314,1,0,0,0,312,310,1,0,0,0,312,313,1,0,0,
      0,313,61,1,0,0,0,314,312,1,0,0,0,46,68,72,76,81,85,89,93,95,101,105,
      109,114,117,122,146,152,154,158,161,166,170,174,178,182,186,190,192,
      198,206,211,213,227,234,239,243,249,257,263,272,274,283,285,295,304,
      306,312
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
class LrcFileContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(LRCNormalParser.TOKEN_EOF, 0);
  LrcFileContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lrcFile;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitLrcFile(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdSectionContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<TerminalNode> SPACEs() => getTokens(LRCNormalParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(LRCNormalParser.TOKEN_SPACE, i);
  IdSectionContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idSection;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitTimedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class EmptyContentTimeLineContext extends ParserRuleContext {
  TimeTagContext? timeTag() => getRuleContext<TimeTagContext>(0);
  TerminalNode? SPACE() => getToken(LRCNormalParser.TOKEN_SPACE, 0);
  EmptyContentTimeLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_emptyContentTimeLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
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
  List<TerminalNode> SPACEs() => getTokens(LRCNormalParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(LRCNormalParser.TOKEN_SPACE, i);
  Lyrics1Context? lyrics1() => getRuleContext<Lyrics1Context>(0);
  LineLevelTimeLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lineLevelTimeLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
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
  TerminalNode? TAG_OPEN() => getToken(LRCNormalParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(LRCNormalParser.TOKEN_COLON, 0);
  TerminalNode? DOT() => getToken(LRCNormalParser.TOKEN_DOT, 0);
  TerminalNode? TAG_CLOSE() => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, 0);
  List<TerminalNode> DIGITs() => getTokens(LRCNormalParser.TOKEN_DIGIT);
  TerminalNode? DIGIT(int i) => getToken(LRCNormalParser.TOKEN_DIGIT, i);
  List<TerminalNode> TIME_NUMs() => getTokens(LRCNormalParser.TOKEN_TIME_NUM);
  TerminalNode? TIME_NUM(int i) => getToken(LRCNormalParser.TOKEN_TIME_NUM, i);
  TimeTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_timeTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitTimeTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ClockFieldsContext extends ParserRuleContext {
  List<NumberContext> numbers() => getRuleContexts<NumberContext>();
  NumberContext? number(int i) => getRuleContext<NumberContext>(i);
  TerminalNode? COLON() => getToken(LRCNormalParser.TOKEN_COLON, 0);
  TerminalNode? DOT() => getToken(LRCNormalParser.TOKEN_DOT, 0);
  ClockFieldsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_clockFields;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitLineText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(LRCNormalParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? NEWLINE() => getToken(LRCNormalParser.TOKEN_NEWLINE, 0);
  AnnotationContext? annotation() => getRuleContext<AnnotationContext>(0);
  LyricsContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyrics;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitLyrics(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LinesContext extends ParserRuleContext {
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  List<LineContext> lines() => getRuleContexts<LineContext>();
  LineContext? line(int i) => getRuleContext<LineContext>(i);
  LinesContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lines;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitLines(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LineContext extends ParserRuleContext {
  List<TerminalNode> SPACEs() => getTokens(LRCNormalParser.TOKEN_SPACE);
  TerminalNode? SPACE(int i) => getToken(LRCNormalParser.TOKEN_SPACE, i);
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
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitEntry(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdLineContext extends ParserRuleContext {
  Token? key;
  TerminalNode? TAG_OPEN() => getToken(LRCNormalParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(LRCNormalParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, 0);
  TerminalNode? ID_KEY() => getToken(LRCNormalParser.TOKEN_ID_KEY, 0);
  ExtraClosingBracketContext? extraClosingBracket() => getRuleContext<ExtraClosingBracketContext>(0);
  IdLineContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idLine;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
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
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCNormalParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  IdValueContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_idValue;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitIdValue(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumericAnnotationContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(LRCNormalParser.TOKEN_TAG_OPEN, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, 0);
  NumericAnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_numericAnnotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitNumericAnnotation(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class NumberContext extends ParserRuleContext {
  TerminalNode? DIGIT() => getToken(LRCNormalParser.TOKEN_DIGIT, 0);
  TerminalNode? TIME_NUM() => getToken(LRCNormalParser.TOKEN_TIME_NUM, 0);
  NumberContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_number;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitNumber(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class AnnotationContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCNormalParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, i);
  TerminalNode? ID_KEY() => getToken(LRCNormalParser.TOKEN_ID_KEY, 0);
  TerminalNode? LYRICS_TEXT() => getToken(LRCNormalParser.TOKEN_LYRICS_TEXT, 0);
  List<TerminalNode> COLONs() => getTokens(LRCNormalParser.TOKEN_COLON);
  TerminalNode? COLON(int i) => getToken(LRCNormalParser.TOKEN_COLON, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  AnnotationContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_annotation;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitMergedLine(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class ExtraClosingBracketContext extends ParserRuleContext {
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCNormalParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, i);
  ExtraClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_extraClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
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
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitBrokenTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MissingClosingBracketContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(LRCNormalParser.TOKEN_TAG_OPEN, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? ID_KEY() => getToken(LRCNormalParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(LRCNormalParser.TOKEN_COLON, 0);
  ClockFieldsContext? clockFields() => getRuleContext<ClockFieldsContext>(0);
  MissingClosingBracketContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_missingClosingBracket;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitMissingClosingBracket(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IncompleteTagContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  IncompleteTagContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_incompleteTag;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitIncompleteTag(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class UnexpectedTextContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  UnexpectedTextContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_unexpectedText;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitUnexpectedText(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class DocumentContext extends ParserRuleContext {
  LinesContext? lines() => getRuleContext<LinesContext>(0);
  TerminalNode? EOF() => getToken(LRCNormalParser.TOKEN_EOF, 0);
  DocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_document;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class MetadataDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(LRCNormalParser.TOKEN_EOF, 0);
  List<IdLineContext> idLines() => getRuleContexts<IdLineContext>();
  IdLineContext? idLine(int i) => getRuleContext<IdLineContext>(i);
  List<SkippedClockContext> skippedClocks() => getRuleContexts<SkippedClockContext>();
  SkippedClockContext? skippedClock(int i) => getRuleContext<SkippedClockContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  MetadataDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitMetadataDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class LyricsDocumentContext extends ParserRuleContext {
  TerminalNode? EOF() => getToken(LRCNormalParser.TOKEN_EOF, 0);
  List<TimedLineContext> timedLines() => getRuleContexts<TimedLineContext>();
  TimedLineContext? timedLine(int i) => getRuleContext<TimedLineContext>(i);
  List<SkippedIdContext> skippedIds() => getRuleContexts<SkippedIdContext>();
  SkippedIdContext? skippedId(int i) => getRuleContext<SkippedIdContext>(i);
  List<BrokenTagContext> brokenTags() => getRuleContexts<BrokenTagContext>();
  BrokenTagContext? brokenTag(int i) => getRuleContext<BrokenTagContext>(i);
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  LyricsDocumentContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_lyricsDocument;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitLyricsDocument(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedClockContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  SkippedClockContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedClock;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitSkippedClock(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class SkippedIdContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(LRCNormalParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(LRCNormalParser.TOKEN_TAG_OPEN, i);
  TerminalNode? ID_KEY() => getToken(LRCNormalParser.TOKEN_ID_KEY, 0);
  TerminalNode? COLON() => getToken(LRCNormalParser.TOKEN_COLON, 0);
  List<AnnotationContext> annotations() => getRuleContexts<AnnotationContext>();
  AnnotationContext? annotation(int i) => getRuleContext<AnnotationContext>(i);
  List<NumericAnnotationContext> numericAnnotations() => getRuleContexts<NumericAnnotationContext>();
  NumericAnnotationContext? numericAnnotation(int i) => getRuleContext<NumericAnnotationContext>(i);
  List<TerminalNode> TAG_CLOSEs() => getTokens(LRCNormalParser.TOKEN_TAG_CLOSE);
  TerminalNode? TAG_CLOSE(int i) => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, i);
  List<TerminalNode> NEWLINEs() => getTokens(LRCNormalParser.TOKEN_NEWLINE);
  TerminalNode? NEWLINE(int i) => getToken(LRCNormalParser.TOKEN_NEWLINE, i);
  SkippedIdContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_skippedId;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitSkippedId(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}
