// Generated from grammars/walaoke/WalaokeParser.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';

import 'WalaokeParserVisitor.dart';
import 'WalaokeParserBaseVisitor.dart';
const int RULE_walaokeFile = 0, RULE_lineLevelTimeLine = 1, RULE_singer = 2,
          RULE_voiceMetadataKey = 3, RULE_idLine = 4, RULE_missingClosingBracket = 5,
          RULE_skippedId = 6, RULE_lrcFile = 7, RULE_idSection = 8, RULE_timeSection = 9,
          RULE_timedLine = 10, RULE_emptyContentTimeLine = 11, RULE_timeTag = 12,
          RULE_clockFields = 13, RULE_lyrics1 = 14, RULE_lyrics2 = 15, RULE_lineText = 16,
          RULE_lyrics = 17, RULE_lines = 18, RULE_line = 19, RULE_entry = 20,
          RULE_idValue = 21, RULE_numericAnnotation = 22, RULE_number = 23,
          RULE_metadataKey = 24, RULE_annotation = 25, RULE_mergedLine = 26,
          RULE_extraClosingBracket = 27, RULE_brokenTag = 28, RULE_incompleteTag = 29,
          RULE_unexpectedText = 30, RULE_document = 31, RULE_metadataDocument = 32,
          RULE_lyricsDocument = 33, RULE_skippedClock = 34;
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
    'walaokeFile', 'lineLevelTimeLine', 'singer', 'voiceMetadataKey', 'idLine',
    'missingClosingBracket', 'skippedId', 'lrcFile', 'idSection', 'timeSection',
    'timedLine', 'emptyContentTimeLine', 'timeTag', 'clockFields', 'lyrics1',
    'lyrics2', 'lineText', 'lyrics', 'lines', 'line', 'entry', 'idValue',
    'numericAnnotation', 'number', 'metadataKey', 'annotation', 'mergedLine',
    'extraClosingBracket', 'brokenTag', 'incompleteTag', 'unexpectedText',
    'document', 'metadataDocument', 'lyricsDocument', 'skippedClock'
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
      state = 70;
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
      state = 72;
      timeTag();
      state = 79;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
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
          timeTag();
        }
        state = 81;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 1, context);
      }
      state = 86;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 3, context)) {
      case 1:
        state = 83;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 82;
          match(TOKEN_SPACE);
        }

        state = 85;
        singer();
        break;
      }
      state = 91;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 4, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 88;
          lyrics();
        }
        state = 93;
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
      state = 94;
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

  VoiceMetadataKeyContext voiceMetadataKey() {
    dynamic _localctx = VoiceMetadataKeyContext(context, state);
    enterRule(_localctx, 6, RULE_voiceMetadataKey);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 97;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
        state = 96;
        number();
      }

      state = 99;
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

  IdLineContext idLine() {
    dynamic _localctx = IdLineContext(context, state);
    enterRule(_localctx, 8, RULE_idLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 101;
      match(TOKEN_TAG_OPEN);
      state = 106;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 6, context)) {
      case 1:
        state = 102;
        _localctx.key = metadataKey();
        state = 103;
        match(TOKEN_COLON);
        break;
      case 2:
        state = 105;
        voiceMetadataKey();
        break;
      }
      state = 108;
      idValue();
      state = 109;
      match(TOKEN_TAG_CLOSE);
      state = 111;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 7, context)) {
      case 1:
        state = 110;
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

  MissingClosingBracketContext missingClosingBracket() {
    dynamic _localctx = MissingClosingBracketContext(context, state);
    enterRule(_localctx, 10, RULE_missingClosingBracket);
    try {
      enterOuterAlt(_localctx, 1);
      state = 113;
      match(TOKEN_TAG_OPEN);
      state = 119;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 8, context)) {
      case 1:
        state = 114;
        metadataKey();
        state = 115;
        match(TOKEN_COLON);
        break;
      case 2:
        state = 117;
        voiceMetadataKey();
        break;
      case 3:
        state = 118;
        clockFields();
        break;
      }
      state = 121;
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

  SkippedIdContext skippedId() {
    dynamic _localctx = SkippedIdContext(context, state);
    enterRule(_localctx, 12, RULE_skippedId);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 123;
      match(TOKEN_TAG_OPEN);
      state = 128;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 9, context)) {
      case 1:
        state = 124;
        metadataKey();
        state = 125;
        match(TOKEN_COLON);
        break;
      case 2:
        state = 127;
        voiceMetadataKey();
        break;
      }
      state = 135;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 133;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 10, context)) {
          case 1:
            state = 130;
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
            state = 131;
            annotation();
            break;
          case 3:
            state = 132;
            numericAnnotation();
            break;
          }
        }
        state = 137;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 11, context);
      }
      state = 141;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 12, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 138;
          match(TOKEN_TAG_CLOSE);
        }
        state = 143;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 12, context);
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
      state = 144;
      lines();
      state = 145;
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
      state = 150;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while (_la == TOKEN_NEWLINE) {
        state = 147;
        match(TOKEN_NEWLINE);
        state = 152;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 167;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 17, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 154;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 153;
            match(TOKEN_SPACE);
          }

          state = 156;
          idLine();
          state = 158;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if (_la == TOKEN_SPACE) {
            state = 157;
            match(TOKEN_SPACE);
          }

          state = 161;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          do {
            state = 160;
            match(TOKEN_NEWLINE);
            state = 163;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
          } while (_la == TOKEN_NEWLINE);
        }
        state = 169;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 17, context);
      }
      state = 177;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_SPACE || _la == TOKEN_TAG_OPEN) {
        state = 171;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 170;
          match(TOKEN_SPACE);
        }

        state = 173;
        idLine();
        state = 175;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 174;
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
      state = 179;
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
    enterRule(_localctx, 20, RULE_timedLine);
    try {
      state = 183;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 21, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 181;
        lineLevelTimeLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 182;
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
    enterRule(_localctx, 22, RULE_emptyContentTimeLine);
    try {
      enterOuterAlt(_localctx, 1);
      state = 185;
      timeTag();
      state = 187;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 22, context)) {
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

  TimeTagContext timeTag() {
    dynamic _localctx = TimeTagContext(context, state);
    enterRule(_localctx, 24, RULE_timeTag);
    int _la;
    try {
      enterOuterAlt(_localctx, 1);
      state = 189;
      match(TOKEN_TAG_OPEN);
      state = 190;
      _localctx.min = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.min = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 191;
      match(TOKEN_COLON);
      state = 192;
      _localctx.sec = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.sec = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 193;
      match(TOKEN_DOT);
      state = 194;
      _localctx.ms = tokenStream.LT(1);
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM)) {
        _localctx.ms = errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 195;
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
      state = 197;
      number();
      state = 198;
      match(TOKEN_COLON);
      state = 199;
      number();
      state = 200;
      match(TOKEN_DOT);
      state = 201;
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
      state = 203;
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
      state = 205;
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
    int _la;
    try {
      state = 219;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 25, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 207;
        extraClosingBracket();
        state = 211;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
          state = 208;
          lyrics();
          state = 213;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
        }
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 215;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        do {
          state = 214;
          lyrics();
          state = 217;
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
    enterRule(_localctx, 34, RULE_lyrics);
    int _la;
    try {
      state = 223;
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
        state = 221;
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
        state = 222;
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
    enterRule(_localctx, 36, RULE_lines);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 231;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 28, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 226;
          errorHandler.sync(this);
          _la = tokenStream.LA(1)!;
          if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
            state = 225;
            line();
          }

          state = 228;
          match(TOKEN_NEWLINE);
        }
        state = 233;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 28, context);
      }
      state = 235;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8182) != 0)) {
        state = 234;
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
    enterRule(_localctx, 38, RULE_line);
    int _la;
    try {
      int _alt;
      state = 257;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 35, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 237;
        match(TOKEN_SPACE);
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 239;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 30, context)) {
        case 1:
          state = 238;
          match(TOKEN_SPACE);
          break;
        }
        state = 241;
        entry();
        state = 251;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 33, context);
        while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
          if (_alt == 1) {
            state = 243;
            errorHandler.sync(this);
            _la = tokenStream.LA(1)!;
            if (_la == TOKEN_SPACE) {
              state = 242;
              match(TOKEN_SPACE);
            }

            state = 247;
            errorHandler.sync(this);
            switch (interpreter!.adaptivePredict(tokenStream, 32, context)) {
            case 1:
              state = 245;
              mergedLine();
              break;
            case 2:
              state = 246;
              brokenTag();
              break;
            }
          }
          state = 253;
          errorHandler.sync(this);
          _alt = interpreter!.adaptivePredict(tokenStream, 33, context);
        }
        state = 255;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
        if (_la == TOKEN_SPACE) {
          state = 254;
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
    enterRule(_localctx, 40, RULE_entry);
    try {
      state = 263;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 36, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 259;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 260;
        timedLine();
        break;
      case 3:
        enterOuterAlt(_localctx, 3);
        state = 261;
        brokenTag();
        break;
      case 4:
        enterOuterAlt(_localctx, 4);
        state = 262;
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

  IdValueContext idValue() {
    dynamic _localctx = IdValueContext(context, state);
    enterRule(_localctx, 42, RULE_idValue);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 270;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 38, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 268;
          errorHandler.sync(this);
          switch (interpreter!.adaptivePredict(tokenStream, 37, context)) {
          case 1:
            state = 265;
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
            state = 266;
            annotation();
            break;
          case 3:
            state = 267;
            numericAnnotation();
            break;
          }
        }
        state = 272;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 38, context);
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
      state = 273;
      match(TOKEN_TAG_OPEN);
      state = 274;
      number();
      state = 275;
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
      state = 277;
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
      state = 280;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      if (_la == TOKEN_DIGIT || _la == TOKEN_TIME_NUM) {
        state = 279;
        number();
      }

      state = 282;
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
      state = 284;
      match(TOKEN_TAG_OPEN);
      state = 285;
      _la = tokenStream.LA(1)!;
      if (!(_la == TOKEN_ID_KEY || _la == TOKEN_LYRICS_TEXT)) {
      errorHandler.recoverInline(this);
      } else {
        if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
        errorHandler.reportMatch(this);
        consume();
      }
      state = 289;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 7958) != 0)) {
        state = 286;
        _la = tokenStream.LA(1)!;
        if (_la <= 0 || ((((_la) & ~0x3f) == 0 && ((1 << _la) & 232) != 0))) {
        errorHandler.recoverInline(this);
        } else {
          if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
          errorHandler.reportMatch(this);
          consume();
        }
        state = 291;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 292;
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
      state = 296;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 41, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 294;
        idLine();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 295;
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
      state = 299;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 298;
          match(TOKEN_TAG_CLOSE);
          break;
        default:
          throw NoViableAltException(this);
        }
        state = 301;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 42, context);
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
      state = 305;
      errorHandler.sync(this);
      switch (interpreter!.adaptivePredict(tokenStream, 43, context)) {
      case 1:
        enterOuterAlt(_localctx, 1);
        state = 303;
        missingClosingBracket();
        break;
      case 2:
        enterOuterAlt(_localctx, 2);
        state = 304;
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

  IncompleteTagContext incompleteTag() {
    dynamic _localctx = IncompleteTagContext(context, state);
    enterRule(_localctx, 58, RULE_incompleteTag);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 307;
      match(TOKEN_TAG_OPEN);
      state = 311;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 44, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 308;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 313;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 44, context);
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
      state = 315;
      errorHandler.sync(this);
      _alt = 1;
      do {
        switch (_alt) {
        case 1:
          state = 314;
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
        state = 317;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 45, context);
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
      state = 319;
      lines();
      state = 320;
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
      state = 328;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8190) != 0)) {
        state = 326;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 46, context)) {
        case 1:
          state = 322;
          idLine();
          break;
        case 2:
          state = 323;
          skippedClock();
          break;
        case 3:
          state = 324;
          brokenTag();
          break;
        case 4:
          state = 325;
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
        state = 330;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
      state = 331;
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
      state = 339;
      errorHandler.sync(this);
      _la = tokenStream.LA(1)!;
      while ((((_la) & ~0x3f) == 0 && ((1 << _la) & 8190) != 0)) {
        state = 337;
        errorHandler.sync(this);
        switch (interpreter!.adaptivePredict(tokenStream, 48, context)) {
        case 1:
          state = 333;
          timedLine();
          break;
        case 2:
          state = 334;
          skippedId();
          break;
        case 3:
          state = 335;
          brokenTag();
          break;
        case 4:
          state = 336;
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
        state = 341;
        errorHandler.sync(this);
        _la = tokenStream.LA(1)!;
      }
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

  SkippedClockContext skippedClock() {
    dynamic _localctx = SkippedClockContext(context, state);
    enterRule(_localctx, 68, RULE_skippedClock);
    int _la;
    try {
      int _alt;
      enterOuterAlt(_localctx, 1);
      state = 344;
      match(TOKEN_TAG_OPEN);
      state = 345;
      number();
      state = 349;
      errorHandler.sync(this);
      _alt = interpreter!.adaptivePredict(tokenStream, 50, context);
      while (_alt != 2 && _alt != ATN.INVALID_ALT_NUMBER) {
        if (_alt == 1) {
          state = 346;
          _la = tokenStream.LA(1)!;
          if (_la <= 0 || (_la == TOKEN_NEWLINE || _la == TOKEN_TAG_OPEN)) {
          errorHandler.recoverInline(this);
          } else {
            if ( tokenStream.LA(1)! == IntStream.EOF ) matchedEOF = true;
            errorHandler.reportMatch(this);
            consume();
          }
        }
        state = 351;
        errorHandler.sync(this);
        _alt = interpreter!.adaptivePredict(tokenStream, 50, context);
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
      4,1,12,353,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,6,
      2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,2,
      14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,2,20,7,20,
      2,21,7,21,2,22,7,22,2,23,7,23,2,24,7,24,2,25,7,25,2,26,7,26,2,27,7,
      27,2,28,7,28,2,29,7,29,2,30,7,30,2,31,7,31,2,32,7,32,2,33,7,33,2,34,
      7,34,1,0,1,0,1,1,1,1,3,1,75,8,1,1,1,5,1,78,8,1,10,1,12,1,81,9,1,1,
      1,3,1,84,8,1,1,1,3,1,87,8,1,1,1,5,1,90,8,1,10,1,12,1,93,9,1,1,2,1,
      2,1,3,3,3,98,8,3,1,3,1,3,1,4,1,4,1,4,1,4,1,4,3,4,107,8,4,1,4,1,4,1,
      4,3,4,112,8,4,1,5,1,5,1,5,1,5,1,5,1,5,3,5,120,8,5,1,5,1,5,1,6,1,6,
      1,6,1,6,1,6,3,6,129,8,6,1,6,1,6,1,6,5,6,134,8,6,10,6,12,6,137,9,6,
      1,6,5,6,140,8,6,10,6,12,6,143,9,6,1,7,1,7,1,7,1,8,5,8,149,8,8,10,8,
      12,8,152,9,8,1,8,3,8,155,8,8,1,8,1,8,3,8,159,8,8,1,8,4,8,162,8,8,11,
      8,12,8,163,5,8,166,8,8,10,8,12,8,169,9,8,1,8,3,8,172,8,8,1,8,1,8,3,
      8,176,8,8,3,8,178,8,8,1,9,1,9,1,10,1,10,3,10,184,8,10,1,11,1,11,3,
      11,188,8,11,1,12,1,12,1,12,1,12,1,12,1,12,1,12,1,12,1,13,1,13,1,13,
      1,13,1,13,1,13,1,14,1,14,1,15,1,15,1,16,1,16,5,16,210,8,16,10,16,12,
      16,213,9,16,1,16,4,16,216,8,16,11,16,12,16,217,3,16,220,8,16,1,17,
      1,17,3,17,224,8,17,1,18,3,18,227,8,18,1,18,5,18,230,8,18,10,18,12,
      18,233,9,18,1,18,3,18,236,8,18,1,19,1,19,3,19,240,8,19,1,19,1,19,3,
      19,244,8,19,1,19,1,19,3,19,248,8,19,5,19,250,8,19,10,19,12,19,253,
      9,19,1,19,3,19,256,8,19,3,19,258,8,19,1,20,1,20,1,20,1,20,3,20,264,
      8,20,1,21,1,21,1,21,5,21,269,8,21,10,21,12,21,272,9,21,1,22,1,22,1,
      22,1,22,1,23,1,23,1,24,3,24,281,8,24,1,24,1,24,1,25,1,25,1,25,5,25,
      288,8,25,10,25,12,25,291,9,25,1,25,1,25,1,26,1,26,3,26,297,8,26,1,
      27,4,27,300,8,27,11,27,12,27,301,1,28,1,28,3,28,306,8,28,1,29,1,29,
      5,29,310,8,29,10,29,12,29,313,9,29,1,30,4,30,316,8,30,11,30,12,30,
      317,1,31,1,31,1,31,1,32,1,32,1,32,1,32,5,32,327,8,32,10,32,12,32,330,
      9,32,1,32,1,32,1,33,1,33,1,33,1,33,5,33,338,8,33,10,33,12,33,341,9,
      33,1,33,1,33,1,34,1,34,1,34,5,34,348,8,34,10,34,12,34,351,9,34,1,34,
      0,0,35,0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,
      44,46,48,50,52,54,56,58,60,62,64,66,68,0,6,2,0,3,3,5,6,1,0,9,10,2,
      0,3,3,5,5,1,0,11,12,2,0,3,3,5,7,1,0,5,5,377,0,70,1,0,0,0,2,72,1,0,
      0,0,4,94,1,0,0,0,6,97,1,0,0,0,8,101,1,0,0,0,10,113,1,0,0,0,12,123,
      1,0,0,0,14,144,1,0,0,0,16,150,1,0,0,0,18,179,1,0,0,0,20,183,1,0,0,
      0,22,185,1,0,0,0,24,189,1,0,0,0,26,197,1,0,0,0,28,203,1,0,0,0,30,205,
      1,0,0,0,32,219,1,0,0,0,34,223,1,0,0,0,36,231,1,0,0,0,38,257,1,0,0,
      0,40,263,1,0,0,0,42,270,1,0,0,0,44,273,1,0,0,0,46,277,1,0,0,0,48,280,
      1,0,0,0,50,284,1,0,0,0,52,296,1,0,0,0,54,299,1,0,0,0,56,305,1,0,0,
      0,58,307,1,0,0,0,60,315,1,0,0,0,62,319,1,0,0,0,64,328,1,0,0,0,66,339,
      1,0,0,0,68,344,1,0,0,0,70,71,3,14,7,0,71,1,1,0,0,0,72,79,3,24,12,0,
      73,75,5,4,0,0,74,73,1,0,0,0,74,75,1,0,0,0,75,76,1,0,0,0,76,78,3,24,
      12,0,77,74,1,0,0,0,78,81,1,0,0,0,79,77,1,0,0,0,79,80,1,0,0,0,80,86,
      1,0,0,0,81,79,1,0,0,0,82,84,5,4,0,0,83,82,1,0,0,0,83,84,1,0,0,0,84,
      85,1,0,0,0,85,87,3,4,2,0,86,83,1,0,0,0,86,87,1,0,0,0,87,91,1,0,0,0,
      88,90,3,34,17,0,89,88,1,0,0,0,90,93,1,0,0,0,91,89,1,0,0,0,91,92,1,
      0,0,0,92,3,1,0,0,0,93,91,1,0,0,0,94,95,5,1,0,0,95,5,1,0,0,0,96,98,
      3,46,23,0,97,96,1,0,0,0,97,98,1,0,0,0,98,99,1,0,0,0,99,100,5,1,0,0,
      100,7,1,0,0,0,101,106,5,5,0,0,102,103,3,48,24,0,103,104,5,7,0,0,104,
      107,1,0,0,0,105,107,3,6,3,0,106,102,1,0,0,0,106,105,1,0,0,0,107,108,
      1,0,0,0,108,109,3,42,21,0,109,111,5,6,0,0,110,112,3,54,27,0,111,110,
      1,0,0,0,111,112,1,0,0,0,112,9,1,0,0,0,113,119,5,5,0,0,114,115,3,48,
      24,0,115,116,5,7,0,0,116,120,1,0,0,0,117,120,3,6,3,0,118,120,3,26,
      13,0,119,114,1,0,0,0,119,117,1,0,0,0,119,118,1,0,0,0,120,121,1,0,0,
      0,121,122,3,42,21,0,122,11,1,0,0,0,123,128,5,5,0,0,124,125,3,48,24,
      0,125,126,5,7,0,0,126,129,1,0,0,0,127,129,3,6,3,0,128,124,1,0,0,0,
      128,127,1,0,0,0,129,135,1,0,0,0,130,134,8,0,0,0,131,134,3,50,25,0,
      132,134,3,44,22,0,133,130,1,0,0,0,133,131,1,0,0,0,133,132,1,0,0,0,
      134,137,1,0,0,0,135,133,1,0,0,0,135,136,1,0,0,0,136,141,1,0,0,0,137,
      135,1,0,0,0,138,140,5,6,0,0,139,138,1,0,0,0,140,143,1,0,0,0,141,139,
      1,0,0,0,141,142,1,0,0,0,142,13,1,0,0,0,143,141,1,0,0,0,144,145,3,36,
      18,0,145,146,5,0,0,1,146,15,1,0,0,0,147,149,5,3,0,0,148,147,1,0,0,
      0,149,152,1,0,0,0,150,148,1,0,0,0,150,151,1,0,0,0,151,167,1,0,0,0,
      152,150,1,0,0,0,153,155,5,4,0,0,154,153,1,0,0,0,154,155,1,0,0,0,155,
      156,1,0,0,0,156,158,3,8,4,0,157,159,5,4,0,0,158,157,1,0,0,0,158,159,
      1,0,0,0,159,161,1,0,0,0,160,162,5,3,0,0,161,160,1,0,0,0,162,163,1,
      0,0,0,163,161,1,0,0,0,163,164,1,0,0,0,164,166,1,0,0,0,165,154,1,0,
      0,0,166,169,1,0,0,0,167,165,1,0,0,0,167,168,1,0,0,0,168,177,1,0,0,
      0,169,167,1,0,0,0,170,172,5,4,0,0,171,170,1,0,0,0,171,172,1,0,0,0,
      172,173,1,0,0,0,173,175,3,8,4,0,174,176,5,4,0,0,175,174,1,0,0,0,175,
      176,1,0,0,0,176,178,1,0,0,0,177,171,1,0,0,0,177,178,1,0,0,0,178,17,
      1,0,0,0,179,180,3,36,18,0,180,19,1,0,0,0,181,184,3,2,1,0,182,184,3,
      22,11,0,183,181,1,0,0,0,183,182,1,0,0,0,184,21,1,0,0,0,185,187,3,24,
      12,0,186,188,5,4,0,0,187,186,1,0,0,0,187,188,1,0,0,0,188,23,1,0,0,
      0,189,190,5,5,0,0,190,191,7,1,0,0,191,192,5,7,0,0,192,193,7,1,0,0,
      193,194,5,8,0,0,194,195,7,1,0,0,195,196,5,6,0,0,196,25,1,0,0,0,197,
      198,3,46,23,0,198,199,5,7,0,0,199,200,3,46,23,0,200,201,5,8,0,0,201,
      202,3,46,23,0,202,27,1,0,0,0,203,204,3,32,16,0,204,29,1,0,0,0,205,
      206,3,32,16,0,206,31,1,0,0,0,207,211,3,54,27,0,208,210,3,34,17,0,209,
      208,1,0,0,0,210,213,1,0,0,0,211,209,1,0,0,0,211,212,1,0,0,0,212,220,
      1,0,0,0,213,211,1,0,0,0,214,216,3,34,17,0,215,214,1,0,0,0,216,217,
      1,0,0,0,217,215,1,0,0,0,217,218,1,0,0,0,218,220,1,0,0,0,219,207,1,
      0,0,0,219,215,1,0,0,0,220,33,1,0,0,0,221,224,8,2,0,0,222,224,3,50,
      25,0,223,221,1,0,0,0,223,222,1,0,0,0,224,35,1,0,0,0,225,227,3,38,19,
      0,226,225,1,0,0,0,226,227,1,0,0,0,227,228,1,0,0,0,228,230,5,3,0,0,
      229,226,1,0,0,0,230,233,1,0,0,0,231,229,1,0,0,0,231,232,1,0,0,0,232,
      235,1,0,0,0,233,231,1,0,0,0,234,236,3,38,19,0,235,234,1,0,0,0,235,
      236,1,0,0,0,236,37,1,0,0,0,237,258,5,4,0,0,238,240,5,4,0,0,239,238,
      1,0,0,0,239,240,1,0,0,0,240,241,1,0,0,0,241,251,3,40,20,0,242,244,
      5,4,0,0,243,242,1,0,0,0,243,244,1,0,0,0,244,247,1,0,0,0,245,248,3,
      52,26,0,246,248,3,56,28,0,247,245,1,0,0,0,247,246,1,0,0,0,248,250,
      1,0,0,0,249,243,1,0,0,0,250,253,1,0,0,0,251,249,1,0,0,0,251,252,1,
      0,0,0,252,255,1,0,0,0,253,251,1,0,0,0,254,256,5,4,0,0,255,254,1,0,
      0,0,255,256,1,0,0,0,256,258,1,0,0,0,257,237,1,0,0,0,257,239,1,0,0,
      0,258,39,1,0,0,0,259,264,3,8,4,0,260,264,3,20,10,0,261,264,3,56,28,
      0,262,264,3,60,30,0,263,259,1,0,0,0,263,260,1,0,0,0,263,261,1,0,0,
      0,263,262,1,0,0,0,264,41,1,0,0,0,265,269,8,0,0,0,266,269,3,50,25,0,
      267,269,3,44,22,0,268,265,1,0,0,0,268,266,1,0,0,0,268,267,1,0,0,0,
      269,272,1,0,0,0,270,268,1,0,0,0,270,271,1,0,0,0,271,43,1,0,0,0,272,
      270,1,0,0,0,273,274,5,5,0,0,274,275,3,46,23,0,275,276,5,6,0,0,276,
      45,1,0,0,0,277,278,7,1,0,0,278,47,1,0,0,0,279,281,3,46,23,0,280,279,
      1,0,0,0,280,281,1,0,0,0,281,282,1,0,0,0,282,283,5,11,0,0,283,49,1,
      0,0,0,284,285,5,5,0,0,285,289,7,3,0,0,286,288,8,4,0,0,287,286,1,0,
      0,0,288,291,1,0,0,0,289,287,1,0,0,0,289,290,1,0,0,0,290,292,1,0,0,
      0,291,289,1,0,0,0,292,293,5,6,0,0,293,51,1,0,0,0,294,297,3,8,4,0,295,
      297,3,20,10,0,296,294,1,0,0,0,296,295,1,0,0,0,297,53,1,0,0,0,298,300,
      5,6,0,0,299,298,1,0,0,0,300,301,1,0,0,0,301,299,1,0,0,0,301,302,1,
      0,0,0,302,55,1,0,0,0,303,306,3,10,5,0,304,306,3,58,29,0,305,303,1,
      0,0,0,305,304,1,0,0,0,306,57,1,0,0,0,307,311,5,5,0,0,308,310,8,2,0,
      0,309,308,1,0,0,0,310,313,1,0,0,0,311,309,1,0,0,0,311,312,1,0,0,0,
      312,59,1,0,0,0,313,311,1,0,0,0,314,316,8,2,0,0,315,314,1,0,0,0,316,
      317,1,0,0,0,317,315,1,0,0,0,317,318,1,0,0,0,318,61,1,0,0,0,319,320,
      3,36,18,0,320,321,5,0,0,1,321,63,1,0,0,0,322,327,3,8,4,0,323,327,3,
      68,34,0,324,327,3,56,28,0,325,327,8,5,0,0,326,322,1,0,0,0,326,323,
      1,0,0,0,326,324,1,0,0,0,326,325,1,0,0,0,327,330,1,0,0,0,328,326,1,
      0,0,0,328,329,1,0,0,0,329,331,1,0,0,0,330,328,1,0,0,0,331,332,5,0,
      0,1,332,65,1,0,0,0,333,338,3,20,10,0,334,338,3,12,6,0,335,338,3,56,
      28,0,336,338,8,5,0,0,337,333,1,0,0,0,337,334,1,0,0,0,337,335,1,0,0,
      0,337,336,1,0,0,0,338,341,1,0,0,0,339,337,1,0,0,0,339,340,1,0,0,0,
      340,342,1,0,0,0,341,339,1,0,0,0,342,343,5,0,0,1,343,67,1,0,0,0,344,
      345,5,5,0,0,345,349,3,46,23,0,346,348,8,2,0,0,347,346,1,0,0,0,348,
      351,1,0,0,0,349,347,1,0,0,0,349,350,1,0,0,0,350,69,1,0,0,0,351,349,
      1,0,0,0,51,74,79,83,86,91,97,106,111,119,128,133,135,141,150,154,158,
      163,167,171,175,177,183,187,211,217,219,223,226,231,235,239,243,247,
      251,255,257,263,268,270,280,289,296,301,305,311,317,326,328,337,339,
      349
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

class VoiceMetadataKeyContext extends ParserRuleContext {
  TerminalNode? VOICE() => getToken(WalaokeParser.TOKEN_VOICE, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  VoiceMetadataKeyContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_voiceMetadataKey;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitVoiceMetadataKey(this);
    } else {
        return visitor.visitChildren(this);
    }
  }
}

class IdLineContext extends ParserRuleContext {
  MetadataKeyContext? key;
  TerminalNode? TAG_OPEN() => getToken(WalaokeParser.TOKEN_TAG_OPEN, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  TerminalNode? TAG_CLOSE() => getToken(WalaokeParser.TOKEN_TAG_CLOSE, 0);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  VoiceMetadataKeyContext? voiceMetadataKey() => getRuleContext<VoiceMetadataKeyContext>(0);
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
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

class MissingClosingBracketContext extends ParserRuleContext {
  TerminalNode? TAG_OPEN() => getToken(WalaokeParser.TOKEN_TAG_OPEN, 0);
  IdValueContext? idValue() => getRuleContext<IdValueContext>(0);
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  VoiceMetadataKeyContext? voiceMetadataKey() => getRuleContext<VoiceMetadataKeyContext>(0);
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

class SkippedIdContext extends ParserRuleContext {
  List<TerminalNode> TAG_OPENs() => getTokens(WalaokeParser.TOKEN_TAG_OPEN);
  TerminalNode? TAG_OPEN(int i) => getToken(WalaokeParser.TOKEN_TAG_OPEN, i);
  MetadataKeyContext? metadataKey() => getRuleContext<MetadataKeyContext>(0);
  TerminalNode? COLON() => getToken(WalaokeParser.TOKEN_COLON, 0);
  VoiceMetadataKeyContext? voiceMetadataKey() => getRuleContext<VoiceMetadataKeyContext>(0);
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

class MetadataKeyContext extends ParserRuleContext {
  TerminalNode? ID_KEY() => getToken(WalaokeParser.TOKEN_ID_KEY, 0);
  NumberContext? number() => getRuleContext<NumberContext>(0);
  MetadataKeyContext([ParserRuleContext? parent, int? invokingState]) : super(parent, invokingState);
  @override
  int get ruleIndex => RULE_metadataKey;
  @override
  T? accept<T>(ParseTreeVisitor<T> visitor) {
    if (visitor is WalaokeParserVisitor<T>) {
     return visitor.visitMetadataKey(this);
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
