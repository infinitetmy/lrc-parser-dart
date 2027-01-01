// Generated from grammars/lrc/LRCNormalLexer.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';


class LRCNormalLexer extends Lexer {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);

  static final List<DFA> _decisionToDFA = List.generate(
        _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int
    TOKEN_BOM = 1, TOKEN_NEWLINE = 2, TOKEN_SPACE = 3, TOKEN_TAG_OPEN = 4,
    TOKEN_TAG_CLOSE = 5, TOKEN_COLON = 6, TOKEN_DOT = 7, TOKEN_DIGIT = 8,
    TOKEN_TIME_NUM = 9, TOKEN_ID_KEY = 10, TOKEN_LYRICS_TEXT = 11;
  @override
  final List<String> channelNames = [
    'DEFAULT_TOKEN_CHANNEL', 'HIDDEN'
  ];

  @override
  final List<String> modeNames = [
    'DEFAULT_MODE'
  ];

  @override
  final List<String> ruleNames = [
    'BOM', 'NEWLINE', 'SPACE', 'TAG_OPEN', 'TAG_CLOSE', 'COLON', 'DOT',
    'DIGIT', 'TIME_NUM', 'ID_KEY', 'LYRICS_TEXT'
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


  LRCNormalLexer(CharStream input) : super(input) {
    interpreter = LexerATNSimulator(_ATN, _decisionToDFA, _sharedContextCache, recog: this);
  }

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  String get grammarFileName => 'LRCNormalLexer.g4';

  @override
  ATN getATN() { return _ATN; }

  static const List<int> _serializedATN = [
      4,0,11,62,6,-1,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,
      7,6,2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,1,0,1,0,1,0,1,0,1,1,1,1,1,1,
      3,1,31,8,1,1,2,4,2,34,8,2,11,2,12,2,35,1,3,1,3,1,4,1,4,1,5,1,5,1,6,
      1,6,1,7,1,7,1,8,1,8,4,8,50,8,8,11,8,12,8,51,1,9,1,9,5,9,56,8,9,10,
      9,12,9,59,9,9,1,10,1,10,0,0,11,1,1,3,2,5,3,7,4,9,5,11,6,13,7,15,8,
      17,9,19,10,21,11,1,0,5,2,0,10,10,13,13,2,0,9,9,32,32,1,0,48,57,3,0,
      65,90,95,95,97,122,5,0,45,45,48,57,65,90,95,95,97,122,65,0,1,1,0,0,
      0,0,3,1,0,0,0,0,5,1,0,0,0,0,7,1,0,0,0,0,9,1,0,0,0,0,11,1,0,0,0,0,13,
      1,0,0,0,0,15,1,0,0,0,0,17,1,0,0,0,0,19,1,0,0,0,0,21,1,0,0,0,1,23,1,
      0,0,0,3,30,1,0,0,0,5,33,1,0,0,0,7,37,1,0,0,0,9,39,1,0,0,0,11,41,1,
      0,0,0,13,43,1,0,0,0,15,45,1,0,0,0,17,47,1,0,0,0,19,53,1,0,0,0,21,60,
      1,0,0,0,23,24,5,65279,0,0,24,25,1,0,0,0,25,26,6,0,0,0,26,2,1,0,0,0,
      27,28,5,13,0,0,28,31,5,10,0,0,29,31,7,0,0,0,30,27,1,0,0,0,30,29,1,
      0,0,0,31,4,1,0,0,0,32,34,7,1,0,0,33,32,1,0,0,0,34,35,1,0,0,0,35,33,
      1,0,0,0,35,36,1,0,0,0,36,6,1,0,0,0,37,38,5,91,0,0,38,8,1,0,0,0,39,
      40,5,93,0,0,40,10,1,0,0,0,41,42,5,58,0,0,42,12,1,0,0,0,43,44,5,46,
      0,0,44,14,1,0,0,0,45,46,7,2,0,0,46,16,1,0,0,0,47,49,7,2,0,0,48,50,
      7,2,0,0,49,48,1,0,0,0,50,51,1,0,0,0,51,49,1,0,0,0,51,52,1,0,0,0,52,
      18,1,0,0,0,53,57,7,3,0,0,54,56,7,4,0,0,55,54,1,0,0,0,56,59,1,0,0,0,
      57,55,1,0,0,0,57,58,1,0,0,0,58,20,1,0,0,0,59,57,1,0,0,0,60,61,9,0,
      0,0,61,22,1,0,0,0,5,0,30,35,51,57,1,0,1,0
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}