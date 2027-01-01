// Generated from grammars/srt/SrtLexer.g4 by ANTLR 4.13.2
// ignore_for_file: unused_import, unused_local_variable, prefer_single_quotes
import 'package:antlr4/antlr4.dart';


class SrtLexer extends Lexer {
  static final checkVersion = () => RuntimeMetaData.checkVersion('4.13.2', RuntimeMetaData.VERSION);

  static final List<DFA> _decisionToDFA = List.generate(
        _ATN.numberOfDecisions, (i) => DFA(_ATN.getDecisionState(i), i));
  static final PredictionContextCache _sharedContextCache = PredictionContextCache();
  static const int
    TOKEN_BOM = 1, TOKEN_NEWLINE = 2, TOKEN_INDEX_LINE = 3, TOKEN_TIMING_LINE = 4,
    TOKEN_TEXT_LINE = 5;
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
    'BOM', 'NEWLINE', 'INDEX_LINE', 'TIMING_LINE', 'TEXT_LINE', 'CLOCK',
    'D', 'H'
  ];

  static final List<String?> _LITERAL_NAMES = [
      null, "'\\uFEFF'"
  ];
  static final List<String?> _SYMBOLIC_NAMES = [
      null, "BOM", "NEWLINE", "INDEX_LINE", "TIMING_LINE", "TEXT_LINE"
  ];
  static final Vocabulary VOCABULARY = VocabularyImpl(_LITERAL_NAMES, _SYMBOLIC_NAMES);

  @override
  Vocabulary get vocabulary {
    return VOCABULARY;
  }


  SrtLexer(CharStream input) : super(input) {
    interpreter = LexerATNSimulator(_ATN, _decisionToDFA, _sharedContextCache, recog: this);
  }

  @override
  List<int> get serializedATN => _serializedATN;

  @override
  String get grammarFileName => 'SrtLexer.g4';

  @override
  ATN getATN() { return _ATN; }

  static const List<int> _serializedATN = [
      4,0,5,106,6,-1,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,
      7,6,2,7,7,7,1,0,1,0,1,1,1,1,1,1,3,1,23,8,1,1,2,5,2,26,8,2,10,2,12,
      2,29,9,2,1,2,4,2,32,8,2,11,2,12,2,33,1,2,5,2,37,8,2,10,2,12,2,40,9,
      2,1,3,5,3,43,8,3,10,3,12,3,46,9,3,1,3,1,3,5,3,50,8,3,10,3,12,3,53,
      9,3,1,3,1,3,1,3,1,3,1,3,5,3,60,8,3,10,3,12,3,63,9,3,1,3,1,3,4,3,67,
      8,3,11,3,12,3,68,1,3,5,3,72,8,3,10,3,12,3,75,9,3,3,3,77,8,3,1,4,4,
      4,80,8,4,11,4,12,4,81,1,5,1,5,1,5,5,5,87,8,5,10,5,12,5,90,9,5,1,5,
      1,5,1,5,1,5,1,5,1,5,1,5,1,5,1,5,1,5,1,5,1,6,1,6,1,7,1,7,0,0,8,1,1,
      3,2,5,3,7,4,9,5,11,0,13,0,15,0,1,0,4,2,0,10,10,13,13,3,0,10,10,13,
      13,65279,65279,1,0,48,57,2,0,9,9,32,32,114,0,1,1,0,0,0,0,3,1,0,0,0,
      0,5,1,0,0,0,0,7,1,0,0,0,0,9,1,0,0,0,1,17,1,0,0,0,3,22,1,0,0,0,5,27,
      1,0,0,0,7,44,1,0,0,0,9,79,1,0,0,0,11,83,1,0,0,0,13,102,1,0,0,0,15,
      104,1,0,0,0,17,18,5,65279,0,0,18,2,1,0,0,0,19,20,5,13,0,0,20,23,5,
      10,0,0,21,23,7,0,0,0,22,19,1,0,0,0,22,21,1,0,0,0,23,4,1,0,0,0,24,26,
      3,15,7,0,25,24,1,0,0,0,26,29,1,0,0,0,27,25,1,0,0,0,27,28,1,0,0,0,28,
      31,1,0,0,0,29,27,1,0,0,0,30,32,3,13,6,0,31,30,1,0,0,0,32,33,1,0,0,
      0,33,31,1,0,0,0,33,34,1,0,0,0,34,38,1,0,0,0,35,37,3,15,7,0,36,35,1,
      0,0,0,37,40,1,0,0,0,38,36,1,0,0,0,38,39,1,0,0,0,39,6,1,0,0,0,40,38,
      1,0,0,0,41,43,3,15,7,0,42,41,1,0,0,0,43,46,1,0,0,0,44,42,1,0,0,0,44,
      45,1,0,0,0,45,47,1,0,0,0,46,44,1,0,0,0,47,51,3,11,5,0,48,50,3,15,7,
      0,49,48,1,0,0,0,50,53,1,0,0,0,51,49,1,0,0,0,51,52,1,0,0,0,52,54,1,
      0,0,0,53,51,1,0,0,0,54,55,5,45,0,0,55,56,5,45,0,0,56,57,5,62,0,0,57,
      61,1,0,0,0,58,60,3,15,7,0,59,58,1,0,0,0,60,63,1,0,0,0,61,59,1,0,0,
      0,61,62,1,0,0,0,62,64,1,0,0,0,63,61,1,0,0,0,64,76,3,11,5,0,65,67,3,
      15,7,0,66,65,1,0,0,0,67,68,1,0,0,0,68,66,1,0,0,0,68,69,1,0,0,0,69,
      73,1,0,0,0,70,72,8,1,0,0,71,70,1,0,0,0,72,75,1,0,0,0,73,71,1,0,0,0,
      73,74,1,0,0,0,74,77,1,0,0,0,75,73,1,0,0,0,76,66,1,0,0,0,76,77,1,0,
      0,0,77,8,1,0,0,0,78,80,8,1,0,0,79,78,1,0,0,0,80,81,1,0,0,0,81,79,1,
      0,0,0,81,82,1,0,0,0,82,10,1,0,0,0,83,84,3,13,6,0,84,88,3,13,6,0,85,
      87,3,13,6,0,86,85,1,0,0,0,87,90,1,0,0,0,88,86,1,0,0,0,88,89,1,0,0,
      0,89,91,1,0,0,0,90,88,1,0,0,0,91,92,5,58,0,0,92,93,3,13,6,0,93,94,
      3,13,6,0,94,95,5,58,0,0,95,96,3,13,6,0,96,97,3,13,6,0,97,98,5,44,0,
      0,98,99,3,13,6,0,99,100,3,13,6,0,100,101,3,13,6,0,101,12,1,0,0,0,102,
      103,7,2,0,0,103,14,1,0,0,0,104,105,7,3,0,0,105,16,1,0,0,0,13,0,22,
      27,33,38,44,51,61,68,73,76,81,88,0
  ];

  static final ATN _ATN =
      ATNDeserializer().deserialize(_serializedATN);
}
