// Generated from grammars/krc/KRCLexer.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';


class KRCLexer extends Lexer {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);

  static final List<DFA> _decisionToDFA = List.generate(
        _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int
    TOKEN_COMMA = 1, TOKEN_WORD_TIME = 2, TOKEN_UNCLOSED_WORD = 3, TOKEN_PARTIAL_WORD = 4,
    TOKEN_BOM = 5, TOKEN_NEWLINE = 6, TOKEN_SPACE = 7, TOKEN_TAG_OPEN = 8,
    TOKEN_TAG_CLOSE = 9, TOKEN_COLON = 10, TOKEN_DOT = 11, TOKEN_DIGIT = 12,
    TOKEN_TIME_NUM = 13, TOKEN_ID_KEY = 14, TOKEN_LYRICS_TEXT = 15;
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
    'COMMA', 'NUMBER', 'WORD_TIME', 'UNCLOSED_WORD', 'PARTIAL_WORD', 'BOM',
    'NEWLINE', 'SPACE', 'TAG_OPEN', 'TAG_CLOSE', 'COLON', 'DOT', 'DIGIT',
    'TIME_NUM', 'ID_KEY', 'LYRICS_TEXT'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "','", null, null, null, "'\\uFEFF'", null, null, "'['", "']'",
      "':'", "'.'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "COMMA", "WORD_TIME", "UNCLOSED_WORD", "PARTIAL_WORD", "BOM",
      "NEWLINE", "SPACE", "TAG_OPEN", "TAG_CLOSE", "COLON", "DOT", "DIGIT",
      "TIME_NUM", "ID_KEY", "LYRICS_TEXT"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }


  KRCLexer(CharStream input) : super(input) {
    interpreter = LexerATNSimulator(_ATN, _decisionToDFA, _sharedContextCache, recog: this);
  }

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  String get grammarFileName => 'KRCLexer.g4';

  @override
  ATN getATN() { return _ATN; }

  static const List<int> _serializedATN = [
      4,0,15,106,6,-1,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,
      6,7,6,2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,
      13,2,14,7,14,2,15,7,15,1,0,1,0,1,1,4,1,37,8,1,11,1,12,1,38,1,2,1,2,
      1,2,1,2,1,2,1,2,1,2,1,2,1,3,1,3,1,3,1,3,1,3,1,3,1,3,1,4,1,4,1,4,1,
      4,5,4,60,8,4,10,4,12,4,63,9,4,1,4,3,4,66,8,4,1,5,1,5,1,5,1,5,1,6,1,
      6,1,6,3,6,75,8,6,1,7,4,7,78,8,7,11,7,12,7,79,1,8,1,8,1,9,1,9,1,10,
      1,10,1,11,1,11,1,12,1,12,1,13,1,13,4,13,94,8,13,11,13,12,13,95,1,14,
      1,14,5,14,100,8,14,10,14,12,14,103,9,14,1,15,1,15,0,0,16,1,1,3,0,5,
      2,7,3,9,4,11,5,13,6,15,7,17,8,19,9,21,10,23,11,25,12,27,13,29,14,31,
      15,1,0,6,1,0,48,57,2,0,44,44,48,57,2,0,10,10,13,13,2,0,9,9,32,32,3,
      0,65,90,95,95,97,122,5,0,45,45,48,57,65,90,95,95,97,122,111,0,1,1,
      0,0,0,0,5,1,0,0,0,0,7,1,0,0,0,0,9,1,0,0,0,0,11,1,0,0,0,0,13,1,0,0,
      0,0,15,1,0,0,0,0,17,1,0,0,0,0,19,1,0,0,0,0,21,1,0,0,0,0,23,1,0,0,0,
      0,25,1,0,0,0,0,27,1,0,0,0,0,29,1,0,0,0,0,31,1,0,0,0,1,33,1,0,0,0,3,
      36,1,0,0,0,5,40,1,0,0,0,7,48,1,0,0,0,9,55,1,0,0,0,11,67,1,0,0,0,13,
      74,1,0,0,0,15,77,1,0,0,0,17,81,1,0,0,0,19,83,1,0,0,0,21,85,1,0,0,0,
      23,87,1,0,0,0,25,89,1,0,0,0,27,91,1,0,0,0,29,97,1,0,0,0,31,104,1,0,
      0,0,33,34,5,44,0,0,34,2,1,0,0,0,35,37,7,0,0,0,36,35,1,0,0,0,37,38,
      1,0,0,0,38,36,1,0,0,0,38,39,1,0,0,0,39,4,1,0,0,0,40,41,5,60,0,0,41,
      42,3,3,1,0,42,43,5,44,0,0,43,44,3,3,1,0,44,45,5,44,0,0,45,46,3,3,1,
      0,46,47,5,62,0,0,47,6,1,0,0,0,48,49,5,60,0,0,49,50,3,3,1,0,50,51,5,
      44,0,0,51,52,3,3,1,0,52,53,5,44,0,0,53,54,3,3,1,0,54,8,1,0,0,0,55,
      56,5,60,0,0,56,57,3,3,1,0,57,61,5,44,0,0,58,60,7,1,0,0,59,58,1,0,0,
      0,60,63,1,0,0,0,61,59,1,0,0,0,61,62,1,0,0,0,62,65,1,0,0,0,63,61,1,
      0,0,0,64,66,5,62,0,0,65,64,1,0,0,0,65,66,1,0,0,0,66,10,1,0,0,0,67,
      68,5,65279,0,0,68,69,1,0,0,0,69,70,6,5,0,0,70,12,1,0,0,0,71,72,5,13,
      0,0,72,75,5,10,0,0,73,75,7,2,0,0,74,71,1,0,0,0,74,73,1,0,0,0,75,14,
      1,0,0,0,76,78,7,3,0,0,77,76,1,0,0,0,78,79,1,0,0,0,79,77,1,0,0,0,79,
      80,1,0,0,0,80,16,1,0,0,0,81,82,5,91,0,0,82,18,1,0,0,0,83,84,5,93,0,
      0,84,20,1,0,0,0,85,86,5,58,0,0,86,22,1,0,0,0,87,88,5,46,0,0,88,24,
      1,0,0,0,89,90,7,0,0,0,90,26,1,0,0,0,91,93,7,0,0,0,92,94,7,0,0,0,93,
      92,1,0,0,0,94,95,1,0,0,0,95,93,1,0,0,0,95,96,1,0,0,0,96,28,1,0,0,0,
      97,101,7,4,0,0,98,100,7,5,0,0,99,98,1,0,0,0,100,103,1,0,0,0,101,99,
      1,0,0,0,101,102,1,0,0,0,102,30,1,0,0,0,103,101,1,0,0,0,104,105,9,0,
      0,0,105,32,1,0,0,0,8,0,38,61,65,74,79,95,101,1,0,1,0
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}