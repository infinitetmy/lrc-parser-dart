// Generated from grammars/lrc/LRCEnhancedLexer.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';


class LRCEnhancedLexer extends Lexer {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);

  static final List<DFA> _decisionToDFA = List.generate(
        _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int
    TOKEN_SUB_TIME_TAG_OPEN = 1, TOKEN_SUB_TIME_TAG_CLOSE = 2, TOKEN_BOM = 3,
    TOKEN_NEWLINE = 4, TOKEN_SPACE = 5, TOKEN_TAG_OPEN = 6, TOKEN_TAG_CLOSE = 7,
    TOKEN_COLON = 8, TOKEN_DOT = 9, TOKEN_DIGIT = 10, TOKEN_TIME_NUM = 11,
    TOKEN_ID_KEY = 12, TOKEN_LYRICS_TEXT = 13;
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
    'SUB_TIME_TAG_OPEN', 'SUB_TIME_TAG_CLOSE', 'BOM', 'NEWLINE', 'SPACE',
    'TAG_OPEN', 'TAG_CLOSE', 'COLON', 'DOT', 'DIGIT', 'TIME_NUM', 'ID_KEY',
    'LYRICS_TEXT'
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


  LRCEnhancedLexer(CharStream input) : super(input) {
    interpreter = LexerATNSimulator(_ATN, _decisionToDFA, _sharedContextCache, recog: this);
  }

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  String get grammarFileName => 'LRCEnhancedLexer.g4';

  @override
  ATN getATN() { return _ATN; }

  static const List<int> _serializedATN = [
      4,0,13,70,6,-1,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,
      7,6,2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,1,0,1,0,
      1,1,1,1,1,2,1,2,1,2,1,2,1,3,1,3,1,3,3,3,39,8,3,1,4,4,4,42,8,4,11,4,
      12,4,43,1,5,1,5,1,6,1,6,1,7,1,7,1,8,1,8,1,9,1,9,1,10,1,10,4,10,58,
      8,10,11,10,12,10,59,1,11,1,11,5,11,64,8,11,10,11,12,11,67,9,11,1,12,
      1,12,0,0,13,1,1,3,2,5,3,7,4,9,5,11,6,13,7,15,8,17,9,19,10,21,11,23,
      12,25,13,1,0,5,2,0,10,10,13,13,2,0,9,9,32,32,1,0,48,57,3,0,65,90,95,
      95,97,122,5,0,45,45,48,57,65,90,95,95,97,122,73,0,1,1,0,0,0,0,3,1,
      0,0,0,0,5,1,0,0,0,0,7,1,0,0,0,0,9,1,0,0,0,0,11,1,0,0,0,0,13,1,0,0,
      0,0,15,1,0,0,0,0,17,1,0,0,0,0,19,1,0,0,0,0,21,1,0,0,0,0,23,1,0,0,0,
      0,25,1,0,0,0,1,27,1,0,0,0,3,29,1,0,0,0,5,31,1,0,0,0,7,38,1,0,0,0,9,
      41,1,0,0,0,11,45,1,0,0,0,13,47,1,0,0,0,15,49,1,0,0,0,17,51,1,0,0,0,
      19,53,1,0,0,0,21,55,1,0,0,0,23,61,1,0,0,0,25,68,1,0,0,0,27,28,5,60,
      0,0,28,2,1,0,0,0,29,30,5,62,0,0,30,4,1,0,0,0,31,32,5,65279,0,0,32,
      33,1,0,0,0,33,34,6,2,0,0,34,6,1,0,0,0,35,36,5,13,0,0,36,39,5,10,0,
      0,37,39,7,0,0,0,38,35,1,0,0,0,38,37,1,0,0,0,39,8,1,0,0,0,40,42,7,1,
      0,0,41,40,1,0,0,0,42,43,1,0,0,0,43,41,1,0,0,0,43,44,1,0,0,0,44,10,
      1,0,0,0,45,46,5,91,0,0,46,12,1,0,0,0,47,48,5,93,0,0,48,14,1,0,0,0,
      49,50,5,58,0,0,50,16,1,0,0,0,51,52,5,46,0,0,52,18,1,0,0,0,53,54,7,
      2,0,0,54,20,1,0,0,0,55,57,7,2,0,0,56,58,7,2,0,0,57,56,1,0,0,0,58,59,
      1,0,0,0,59,57,1,0,0,0,59,60,1,0,0,0,60,22,1,0,0,0,61,65,7,3,0,0,62,
      64,7,4,0,0,63,62,1,0,0,0,64,67,1,0,0,0,65,63,1,0,0,0,65,66,1,0,0,0,
      66,24,1,0,0,0,67,65,1,0,0,0,68,69,9,0,0,0,69,26,1,0,0,0,5,0,38,43,
      59,65,1,0,1,0
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}