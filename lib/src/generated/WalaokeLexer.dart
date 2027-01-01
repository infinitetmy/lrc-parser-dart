// Generated from grammars/walaoke/WalaokeLexer.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';


class WalaokeLexer extends Lexer {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);

  static final List<DFA> _decisionToDFA = List.generate(
        _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int
    TOKEN_VOICE = 1, TOKEN_BOM = 2, TOKEN_NEWLINE = 3, TOKEN_SPACE = 4,
    TOKEN_TAG_OPEN = 5, TOKEN_TAG_CLOSE = 6, TOKEN_COLON = 7, TOKEN_DOT = 8,
    TOKEN_DIGIT = 9, TOKEN_TIME_NUM = 10, TOKEN_ID_KEY = 11, TOKEN_LYRICS_TEXT = 12;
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
    'VOICE', 'BOM', 'NEWLINE', 'SPACE', 'TAG_OPEN', 'TAG_CLOSE', 'COLON',
    'DOT', 'DIGIT', 'TIME_NUM', 'ID_KEY', 'LYRICS_TEXT'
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


  WalaokeLexer(CharStream input) : super(input) {
    interpreter = LexerATNSimulator(_ATN, _decisionToDFA, _sharedContextCache, recog: this);
  }

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  String get grammarFileName => 'WalaokeLexer.g4';

  @override
  ATN getATN() { return _ATN; }

  static const List<int> _serializedATN = [
      4,0,12,67,6,-1,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,
      7,6,2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,1,0,1,0,1,0,1,1,1,
      1,1,1,1,1,1,2,1,2,1,2,3,2,36,8,2,1,3,4,3,39,8,3,11,3,12,3,40,1,4,1,
      4,1,5,1,5,1,6,1,6,1,7,1,7,1,8,1,8,1,9,1,9,4,9,55,8,9,11,9,12,9,56,
      1,10,1,10,5,10,61,8,10,10,10,12,10,64,9,10,1,11,1,11,0,0,12,1,1,3,
      2,5,3,7,4,9,5,11,6,13,7,15,8,17,9,19,10,21,11,23,12,1,0,6,3,0,68,68,
      70,70,77,77,2,0,10,10,13,13,2,0,9,9,32,32,1,0,48,57,3,0,65,90,95,95,
      97,122,5,0,45,45,48,57,65,90,95,95,97,122,70,0,1,1,0,0,0,0,3,1,0,0,
      0,0,5,1,0,0,0,0,7,1,0,0,0,0,9,1,0,0,0,0,11,1,0,0,0,0,13,1,0,0,0,0,
      15,1,0,0,0,0,17,1,0,0,0,0,19,1,0,0,0,0,21,1,0,0,0,0,23,1,0,0,0,1,25,
      1,0,0,0,3,28,1,0,0,0,5,35,1,0,0,0,7,38,1,0,0,0,9,42,1,0,0,0,11,44,
      1,0,0,0,13,46,1,0,0,0,15,48,1,0,0,0,17,50,1,0,0,0,19,52,1,0,0,0,21,
      58,1,0,0,0,23,65,1,0,0,0,25,26,7,0,0,0,26,27,5,58,0,0,27,2,1,0,0,0,
      28,29,5,65279,0,0,29,30,1,0,0,0,30,31,6,1,0,0,31,4,1,0,0,0,32,33,5,
      13,0,0,33,36,5,10,0,0,34,36,7,1,0,0,35,32,1,0,0,0,35,34,1,0,0,0,36,
      6,1,0,0,0,37,39,7,2,0,0,38,37,1,0,0,0,39,40,1,0,0,0,40,38,1,0,0,0,
      40,41,1,0,0,0,41,8,1,0,0,0,42,43,5,91,0,0,43,10,1,0,0,0,44,45,5,93,
      0,0,45,12,1,0,0,0,46,47,5,58,0,0,47,14,1,0,0,0,48,49,5,46,0,0,49,16,
      1,0,0,0,50,51,7,3,0,0,51,18,1,0,0,0,52,54,7,3,0,0,53,55,7,3,0,0,54,
      53,1,0,0,0,55,56,1,0,0,0,56,54,1,0,0,0,56,57,1,0,0,0,57,20,1,0,0,0,
      58,62,7,4,0,0,59,61,7,5,0,0,60,59,1,0,0,0,61,64,1,0,0,0,62,60,1,0,
      0,0,62,63,1,0,0,0,63,22,1,0,0,0,64,62,1,0,0,0,65,66,9,0,0,0,66,24,
      1,0,0,0,5,0,35,40,56,62,1,0,1,0
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}