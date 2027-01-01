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
          RULE_number = 18, RULE_metadataKey = 19, RULE_annotation = 20,
          RULE_mergedLine = 21, RULE_extraClosingBracket = 22, RULE_brokenTag = 23,
          RULE_missingClosingBracket = 24, RULE_incompleteTag = 25, RULE_unexpectedText = 26,
          RULE_document = 27, RULE_metadataDocument = 28, RULE_lyricsDocument = 29,
          RULE_skippedClock = 30, RULE_skippedId = 31;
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
    'numericAnnotation', 'number', 'metadataKey', 'annotation', 'mergedLine',
    'extraClosingBracket', 'brokenTag', 'missingClosingBracket', 'incompleteTag',
    'unexpectedText', 'document', 'metadataDocument', 'lyricsDocument',
    'skippedClock', 'skippedId'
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
      state = 64;
      lines();
      state = 65;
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
      state = 70;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 67;
        match(TOKEN_NEWLINE);
        state = 72;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 87;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 74;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 73;
            match(TOKEN_SPACE);
          }

          state = 76;
          idLine();
          state = 78;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 77;
            match(TOKEN_SPACE);
          }

          state = 81;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 80;
            match(TOKEN_NEWLINE);
            state = 83;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 89;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
      }
      state = 97;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 91;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 90;
          match(TOKEN_SPACE);
        }

        state = 93;
        idLine();
        state = 95;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 94;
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
      state = 99;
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
      state = 103;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 8, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 101;
        lineLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 102;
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
      state = 105;
      timeTag();
      state = 107;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 9, context)) {
      case 1:
        state = 106;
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
      state = 124;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 13, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 109;
        timeTag();
        state = 114;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 111;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 110;
              match(TOKEN_SPACE);
            }

            state = 113;
            timeTag();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 116;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
        } while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER);
        state = 119;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 12, context)) {
        case 1:
          state = 118;
          lyrics2();
          break;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 121;
        timeTag();
        state = 122;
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
      state = 126;
      match(TOKEN_TAG_OPEN);
      state = 127;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 128;
      match(TOKEN_COLON);
      state = 129;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 130;
      match(TOKEN_DOT);
      state = 131;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 132;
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
      state = 134;
      number();
      state = 135;
      match(TOKEN_COLON);
      state = 136;
      number();
      state = 137;
      match(TOKEN_DOT);
      state = 138;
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

  Lyrics2Context lyrics2() {
    dynamic _localctx = Lyrics2Context(context, state);
    enterRule(_localctx, 18, RULE_lyrics2);
    try {
      enterOuterAlt(_localctx, 1);
      state = 142;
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
      state = 156;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 16, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 144;
        extraClosingBracket();
        state = 148;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 14, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 145;
            lyrics();
          }
          state = 150;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 14, context);
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 152;
        errorHandler.sync(this);
        _alt = 1;
        do {
          switch (_alt) {
          case 1:
            state = 151;
            lyrics();
            break;
          default:
            throw NoViableAltException(this);
          }
          state = 154;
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
      state = 160;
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
        state = 158;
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
        state = 159;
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
      state = 168;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 19, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 163;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4090) != 0)) {
            state = 162;
            line();
          }

          state = 165;
          match(TOKEN_NEWLINE);
        }
        state = 170;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 19, context);
      }
      state = 172;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4090) != 0)) {
        state = 171;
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
      state = 194;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 26, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 174;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 176;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 21, context)) {
        case 1:
          state = 175;
          match(TOKEN_SPACE);
          break;
        }
        state = 178;
        entry();
        state = 188;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 24, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 180;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 179;
              match(TOKEN_SPACE);
            }

            state = 184;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 23, context)) {
            case 1:
              state = 182;
              mergedLine();
              break;
            case 2:
              state = 183;
              brokenTag();
              break;
            }
          }
          state = 190;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 24, context);
        }
        state = 192;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 191;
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
      state = 200;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 27, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 196;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 197;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 198;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 199;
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
      state = 202;
      match(TOKEN_TAG_OPEN);
      state = 203;
      _localctx.key = metadataKey();
      state = 204;
      match(TOKEN_COLON);
      state = 205;
      idValue();
      state = 206;
      match(TOKEN_TAG_CLOSE);
      state = 208;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 28, context)) {
      case 1:
        state = 207;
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
      state = 215;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 30, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 213;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 29, context)) {
          case 1:
            state = 210;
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
            state = 211;
            annotation();
            break;
          case 3:
            state = 212;
            numericAnnotation();
            break;
          }
        }
        state = 217;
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
      state = 218;
      match(TOKEN_TAG_OPEN);
      state = 219;
      number();
      state = 220;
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
      state = 222;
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
    enterRule(_localctx, 38, RULE_metadataKey);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 225;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
        state = 224;
        number();
      }

      state = 227;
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
    enterRule(_localctx, 40, RULE_annotation);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 229;
      match(TOKEN_TAG_OPEN);
      state = 230;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 234;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 3978) != 0)) {
        state = 231;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 116) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 236;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 237;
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
    enterRule(_localctx, 42, RULE_mergedLine);
    try {
      state = 241;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 33, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 239;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 240;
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
    enterRule(_localctx, 44, RULE_extraClosingBracket);
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 244;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 243;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 246;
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
    enterRule(_localctx, 46, RULE_brokenTag);
    try {
      state = 250;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 35, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 248;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 249;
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
    enterRule(_localctx, 48, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 252;
      match(TOKEN_TAG_OPEN);
      state = 257;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 36, context)) {
      case 1:
        state = 253;
        metadataKey();
        state = 254;
        match(TOKEN_COLON);
        break;
      case 2:
        state = 256;
        clockFields();
        break;
      }
      state = 259;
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
    enterRule(_localctx, 50, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 261;
      match(TOKEN_TAG_OPEN);
      state = 265;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 37, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 262;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 267;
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
    enterRule(_localctx, 52, RULE_unexpectedText);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 269;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 268;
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
        state = 271;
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
    enterRule(_localctx, 54, RULE_document);
    try {
      enterOuterAlt(_localctx, 1);
      state = 273;
      lines();
      state = 274;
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
    enterRule(_localctx, 56, RULE_metadataDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 282;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4094) != 0)) {
        state = 280;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 39, context)) {
        case 1:
          state = 276;
          idLine();
          break;
        case 2:
          state = 277;
          skippedClock();
          break;
        case 3:
          state = 278;
          brokenTag();
          break;
        case 4:
          state = 279;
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
        state = 284;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 285;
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
    enterRule(_localctx, 58, RULE_lyricsDocument);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 293;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 4094) != 0)) {
        state = 291;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 41, context)) {
        case 1:
          state = 287;
          timedLine();
          break;
        case 2:
          state = 288;
          skippedId();
          break;
        case 3:
          state = 289;
          brokenTag();
          break;
        case 4:
          state = 290;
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
        state = 295;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 296;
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
    enterRule(_localctx, 60, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 298;
      match(TOKEN_TAG_OPEN);
      state = 299;
      number();
      state = 303;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 43, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 300;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 305;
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
    enterRule(_localctx, 62, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 306;
      match(TOKEN_TAG_OPEN);
      state = 307;
      metadataKey();
      state = 308;
      match(TOKEN_COLON);
      state = 314;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 45, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 312;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 44, context)) {
          case 1:
            state = 309;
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
            state = 310;
            annotation();
            break;
          case 3:
            state = 311;
            numericAnnotation();
            break;
          }
        }
        state = 316;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 45, context);
      }
      state = 320;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 46, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 317;
          match(TOKEN_TAG_CLOSE);
        }
        state = 322;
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
      4,1,11,324,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,2,30,7,30,2,31,7,31,1,0,1,0,1,0,1,1,5,1,69,
      8,1,10,1,12,1,72,9,1,1,1,3,1,75,8,1,1,1,1,1,3,1,79,8,1,1,1,4,1,82,
      8,1,11,1,12,1,83,5,1,86,8,1,10,1,12,1,89,9,1,1,1,3,1,92,8,1,1,1,1,
      1,3,1,96,8,1,3,1,98,8,1,1,2,1,2,1,3,1,3,3,3,104,8,3,1,4,1,4,3,4,108,
      8,4,1,5,1,5,3,5,112,8,5,1,5,4,5,115,8,5,11,5,12,5,116,1,5,3,5,120,
      8,5,1,5,1,5,1,5,3,5,125,8,5,1,6,1,6,1,6,1,6,1,6,1,6,1,6,1,6,1,7,1,
      7,1,7,1,7,1,7,1,7,1,8,1,8,1,9,1,9,1,10,1,10,5,10,147,8,10,10,10,12,
      10,150,9,10,1,10,4,10,153,8,10,11,10,12,10,154,3,10,157,8,10,1,11,
      1,11,3,11,161,8,11,1,12,3,12,164,8,12,1,12,5,12,167,8,12,10,12,12,
      12,170,9,12,1,12,3,12,173,8,12,1,13,1,13,3,13,177,8,13,1,13,1,13,3,
      13,181,8,13,1,13,1,13,3,13,185,8,13,5,13,187,8,13,10,13,12,13,190,
      9,13,1,13,3,13,193,8,13,3,13,195,8,13,1,14,1,14,1,14,1,14,3,14,201,
      8,14,1,15,1,15,1,15,1,15,1,15,1,15,3,15,209,8,15,1,16,1,16,1,16,5,
      16,214,8,16,10,16,12,16,217,9,16,1,17,1,17,1,17,1,17,1,18,1,18,1,19,
      3,19,226,8,19,1,19,1,19,1,20,1,20,1,20,5,20,233,8,20,10,20,12,20,236,
      9,20,1,20,1,20,1,21,1,21,3,21,242,8,21,1,22,4,22,245,8,22,11,22,12,
      22,246,1,23,1,23,3,23,251,8,23,1,24,1,24,1,24,1,24,1,24,3,24,258,8,
      24,1,24,1,24,1,25,1,25,5,25,264,8,25,10,25,12,25,267,9,25,1,26,4,26,
      270,8,26,11,26,12,26,271,1,27,1,27,1,27,1,28,1,28,1,28,1,28,5,28,281,
      8,28,10,28,12,28,284,9,28,1,28,1,28,1,29,1,29,1,29,1,29,5,29,292,8,
      29,10,29,12,29,295,9,29,1,29,1,29,1,30,1,30,1,30,5,30,302,8,30,10,
      30,12,30,305,9,30,1,31,1,31,1,31,1,31,1,31,1,31,5,31,313,8,31,10,31,
      12,31,316,9,31,1,31,5,31,319,8,31,10,31,12,31,322,9,31,1,31,0,0,32,
      0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44,46,
      48,50,52,54,56,58,60,62,0,6,1,0,8,9,2,0,2,2,4,4,2,0,2,2,4,5,1,0,10,
      11,2,0,2,2,4,6,1,0,4,4,346,0,64,1,0,0,0,2,70,1,0,0,0,4,99,1,0,0,0,
      6,103,1,0,0,0,8,105,1,0,0,0,10,124,1,0,0,0,12,126,1,0,0,0,14,134,1,
      0,0,0,16,140,1,0,0,0,18,142,1,0,0,0,20,156,1,0,0,0,22,160,1,0,0,0,
      24,168,1,0,0,0,26,194,1,0,0,0,28,200,1,0,0,0,30,202,1,0,0,0,32,215,
      1,0,0,0,34,218,1,0,0,0,36,222,1,0,0,0,38,225,1,0,0,0,40,229,1,0,0,
      0,42,241,1,0,0,0,44,244,1,0,0,0,46,250,1,0,0,0,48,252,1,0,0,0,50,261,
      1,0,0,0,52,269,1,0,0,0,54,273,1,0,0,0,56,282,1,0,0,0,58,293,1,0,0,
      0,60,298,1,0,0,0,62,306,1,0,0,0,64,65,3,24,12,0,65,66,5,0,0,1,66,1,
      1,0,0,0,67,69,5,2,0,0,68,67,1,0,0,0,69,72,1,0,0,0,70,68,1,0,0,0,70,
      71,1,0,0,0,71,87,1,0,0,0,72,70,1,0,0,0,73,75,5,3,0,0,74,73,1,0,0,0,
      74,75,1,0,0,0,75,76,1,0,0,0,76,78,3,30,15,0,77,79,5,3,0,0,78,77,1,
      0,0,0,78,79,1,0,0,0,79,81,1,0,0,0,80,82,5,2,0,0,81,80,1,0,0,0,82,83,
      1,0,0,0,83,81,1,0,0,0,83,84,1,0,0,0,84,86,1,0,0,0,85,74,1,0,0,0,86,
      89,1,0,0,0,87,85,1,0,0,0,87,88,1,0,0,0,88,97,1,0,0,0,89,87,1,0,0,0,
      90,92,5,3,0,0,91,90,1,0,0,0,91,92,1,0,0,0,92,93,1,0,0,0,93,95,3,30,
      15,0,94,96,5,3,0,0,95,94,1,0,0,0,95,96,1,0,0,0,96,98,1,0,0,0,97,91,
      1,0,0,0,97,98,1,0,0,0,98,3,1,0,0,0,99,100,3,24,12,0,100,5,1,0,0,0,
      101,104,3,10,5,0,102,104,3,8,4,0,103,101,1,0,0,0,103,102,1,0,0,0,104,
      7,1,0,0,0,105,107,3,12,6,0,106,108,5,3,0,0,107,106,1,0,0,0,107,108,
      1,0,0,0,108,9,1,0,0,0,109,114,3,12,6,0,110,112,5,3,0,0,111,110,1,0,
      0,0,111,112,1,0,0,0,112,113,1,0,0,0,113,115,3,12,6,0,114,111,1,0,0,
      0,115,116,1,0,0,0,116,114,1,0,0,0,116,117,1,0,0,0,117,119,1,0,0,0,
      118,120,3,18,9,0,119,118,1,0,0,0,119,120,1,0,0,0,120,125,1,0,0,0,121,
      122,3,12,6,0,122,123,3,16,8,0,123,125,1,0,0,0,124,109,1,0,0,0,124,
      121,1,0,0,0,125,11,1,0,0,0,126,127,5,4,0,0,127,128,7,0,0,0,128,129,
      5,6,0,0,129,130,7,0,0,0,130,131,5,7,0,0,131,132,7,0,0,0,132,133,5,
      5,0,0,133,13,1,0,0,0,134,135,3,36,18,0,135,136,5,6,0,0,136,137,3,36,
      18,0,137,138,5,7,0,0,138,139,3,36,18,0,139,15,1,0,0,0,140,141,3,20,
      10,0,141,17,1,0,0,0,142,143,3,20,10,0,143,19,1,0,0,0,144,148,3,44,
      22,0,145,147,3,22,11,0,146,145,1,0,0,0,147,150,1,0,0,0,148,146,1,0,
      0,0,148,149,1,0,0,0,149,157,1,0,0,0,150,148,1,0,0,0,151,153,3,22,11,
      0,152,151,1,0,0,0,153,154,1,0,0,0,154,152,1,0,0,0,154,155,1,0,0,0,
      155,157,1,0,0,0,156,144,1,0,0,0,156,152,1,0,0,0,157,21,1,0,0,0,158,
      161,8,1,0,0,159,161,3,40,20,0,160,158,1,0,0,0,160,159,1,0,0,0,161,
      23,1,0,0,0,162,164,3,26,13,0,163,162,1,0,0,0,163,164,1,0,0,0,164,165,
      1,0,0,0,165,167,5,2,0,0,166,163,1,0,0,0,167,170,1,0,0,0,168,166,1,
      0,0,0,168,169,1,0,0,0,169,172,1,0,0,0,170,168,1,0,0,0,171,173,3,26,
      13,0,172,171,1,0,0,0,172,173,1,0,0,0,173,25,1,0,0,0,174,195,5,3,0,
      0,175,177,5,3,0,0,176,175,1,0,0,0,176,177,1,0,0,0,177,178,1,0,0,0,
      178,188,3,28,14,0,179,181,5,3,0,0,180,179,1,0,0,0,180,181,1,0,0,0,
      181,184,1,0,0,0,182,185,3,42,21,0,183,185,3,46,23,0,184,182,1,0,0,
      0,184,183,1,0,0,0,185,187,1,0,0,0,186,180,1,0,0,0,187,190,1,0,0,0,
      188,186,1,0,0,0,188,189,1,0,0,0,189,192,1,0,0,0,190,188,1,0,0,0,191,
      193,5,3,0,0,192,191,1,0,0,0,192,193,1,0,0,0,193,195,1,0,0,0,194,174,
      1,0,0,0,194,176,1,0,0,0,195,27,1,0,0,0,196,201,3,30,15,0,197,201,3,
      6,3,0,198,201,3,46,23,0,199,201,3,52,26,0,200,196,1,0,0,0,200,197,
      1,0,0,0,200,198,1,0,0,0,200,199,1,0,0,0,201,29,1,0,0,0,202,203,5,4,
      0,0,203,204,3,38,19,0,204,205,5,6,0,0,205,206,3,32,16,0,206,208,5,
      5,0,0,207,209,3,44,22,0,208,207,1,0,0,0,208,209,1,0,0,0,209,31,1,0,
      0,0,210,214,8,2,0,0,211,214,3,40,20,0,212,214,3,34,17,0,213,210,1,
      0,0,0,213,211,1,0,0,0,213,212,1,0,0,0,214,217,1,0,0,0,215,213,1,0,
      0,0,215,216,1,0,0,0,216,33,1,0,0,0,217,215,1,0,0,0,218,219,5,4,0,0,
      219,220,3,36,18,0,220,221,5,5,0,0,221,35,1,0,0,0,222,223,7,0,0,0,223,
      37,1,0,0,0,224,226,3,36,18,0,225,224,1,0,0,0,225,226,1,0,0,0,226,227,
      1,0,0,0,227,228,5,10,0,0,228,39,1,0,0,0,229,230,5,4,0,0,230,234,7,
      3,0,0,231,233,8,4,0,0,232,231,1,0,0,0,233,236,1,0,0,0,234,232,1,0,
      0,0,234,235,1,0,0,0,235,237,1,0,0,0,236,234,1,0,0,0,237,238,5,5,0,
      0,238,41,1,0,0,0,239,242,3,30,15,0,240,242,3,6,3,0,241,239,1,0,0,0,
      241,240,1,0,0,0,242,43,1,0,0,0,243,245,5,5,0,0,244,243,1,0,0,0,245,
      246,1,0,0,0,246,244,1,0,0,0,246,247,1,0,0,0,247,45,1,0,0,0,248,251,
      3,48,24,0,249,251,3,50,25,0,250,248,1,0,0,0,250,249,1,0,0,0,251,47,
      1,0,0,0,252,257,5,4,0,0,253,254,3,38,19,0,254,255,5,6,0,0,255,258,
      1,0,0,0,256,258,3,14,7,0,257,253,1,0,0,0,257,256,1,0,0,0,258,259,1,
      0,0,0,259,260,3,32,16,0,260,49,1,0,0,0,261,265,5,4,0,0,262,264,8,1,
      0,0,263,262,1,0,0,0,264,267,1,0,0,0,265,263,1,0,0,0,265,266,1,0,0,
      0,266,51,1,0,0,0,267,265,1,0,0,0,268,270,8,1,0,0,269,268,1,0,0,0,270,
      271,1,0,0,0,271,269,1,0,0,0,271,272,1,0,0,0,272,53,1,0,0,0,273,274,
      3,24,12,0,274,275,5,0,0,1,275,55,1,0,0,0,276,281,3,30,15,0,277,281,
      3,60,30,0,278,281,3,46,23,0,279,281,8,5,0,0,280,276,1,0,0,0,280,277,
      1,0,0,0,280,278,1,0,0,0,280,279,1,0,0,0,281,284,1,0,0,0,282,280,1,
      0,0,0,282,283,1,0,0,0,283,285,1,0,0,0,284,282,1,0,0,0,285,286,5,0,
      0,1,286,57,1,0,0,0,287,292,3,6,3,0,288,292,3,62,31,0,289,292,3,46,
      23,0,290,292,8,5,0,0,291,287,1,0,0,0,291,288,1,0,0,0,291,289,1,0,0,
      0,291,290,1,0,0,0,292,295,1,0,0,0,293,291,1,0,0,0,293,294,1,0,0,0,
      294,296,1,0,0,0,295,293,1,0,0,0,296,297,5,0,0,1,297,59,1,0,0,0,298,
      299,5,4,0,0,299,303,3,36,18,0,300,302,8,1,0,0,301,300,1,0,0,0,302,
      305,1,0,0,0,303,301,1,0,0,0,303,304,1,0,0,0,304,61,1,0,0,0,305,303,
      1,0,0,0,306,307,5,4,0,0,307,308,3,38,19,0,308,314,5,6,0,0,309,313,
      8,2,0,0,310,313,3,40,20,0,311,313,3,34,17,0,312,309,1,0,0,0,312,310,
      1,0,0,0,312,311,1,0,0,0,313,316,1,0,0,0,314,312,1,0,0,0,314,315,1,
      0,0,0,315,320,1,0,0,0,316,314,1,0,0,0,317,319,5,5,0,0,318,317,1,0,
      0,0,319,322,1,0,0,0,320,318,1,0,0,0,320,321,1,0,0,0,321,63,1,0,0,0,
      322,320,1,0,0,0,47,70,74,78,83,87,91,95,97,103,107,111,116,119,124,
      148,154,156,160,163,168,172,176,180,184,188,192,194,200,208,213,215,
      225,234,241,246,250,257,265,271,280,282,291,293,303,312,314,320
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
  MetadataKeyContext? key;
  TerminalNode? TAG_OPEN() => getToken(LRCNormalParser.TOKEN_TAG_OPEN, 0);
  TerminalNode? COLON() => getToken(LRCNormalParser.TOKEN_COLON, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(LRCNormalParser.TOKEN_TAG_CLOSE, 0);
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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

class MetadataKeyContext extends ParserRuleContext {
  TerminalNode? ID_KEY() => getToken(LRCNormalParser.TOKEN_ID_KEY, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  MetadataKeyContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataKey;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is LRCNormalParserVisitor<T>) {
     return visitor.visitMetadataKey(this);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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
