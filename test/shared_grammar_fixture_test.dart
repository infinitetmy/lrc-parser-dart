import 'dart:convert';
import 'dart:io';
import 'package:test/test.dart';
import 'package:antlr4/antlr4.dart';
import 'package:lrc_parser/lrc_parser.dart';
import 'package:lrc_parser/src/generated/LRCNormalLexer.dart' as normal_lex;
import 'package:lrc_parser/src/generated/LRCNormalParser.dart' as normal_parse;
import 'package:lrc_parser/src/generated/LRCEnhancedLexer.dart' as enhanced_lex;
import 'package:lrc_parser/src/generated/LRCEnhancedParser.dart'
    as enhanced_parse;
import 'package:lrc_parser/src/generated/WalaokeLexer.dart' as walaoke_lex;
import 'package:lrc_parser/src/generated/WalaokeParser.dart' as walaoke_parse;
import 'package:lrc_parser/src/generated/QRCLexer.dart' as qrc_lex;
import 'package:lrc_parser/src/generated/QRCParser.dart' as qrc_parse;
import 'package:lrc_parser/src/generated/KRCLexer.dart' as krc_lex;
import 'package:lrc_parser/src/generated/KRCParser.dart' as krc_parse;
import 'package:lrc_parser/src/generated/SrtLexer.dart' as srt_lex;
import 'package:lrc_parser/src/generated/SrtParser.dart' as srt_parse;
import 'package:lrc_parser/src/generated/VttLexer.dart' as webvtt_lex;
import 'package:lrc_parser/src/generated/VttParser.dart' as webvtt_parse;
import 'package:lrc_parser/src/generated/AssLexer.dart' as ass_lex;
import 'package:lrc_parser/src/generated/AssParser.dart' as ass_parse;

class Errors extends BaseErrorListener {
  final positions = <List<int>>[];
  @override
  void syntaxError(Recognizer recognizer, Object? offendingSymbol, int? line,
      int column, String msg, RecognitionException? e) {
    positions.add([line ?? 1, column]);
  }
}

const recovery = {
  'missingClosingBracket',
  'extraClosingBracket',
  'incompleteTag',
  'missingWordClose',
  'incompleteWordTag',
  'mergedLine',
  'unexpectedText'
};
const selectedRules = {
  'idLine',
  'timedLine',
  'timeTag',
  'subtimeTag',
  'singer',
  'wordTime',
  'wordText',
  'untimedText',
  'annotation',
  'numericAnnotation',
  'repeatedTimeTag',
  'cue',
  'textLine',
  'headerLine',
  'identifierLine',
  'otherBlock',
  'block',
  'record'
};
const keepTokens = {
  'XML_START',
  'XML_END',
  'VOICE',
  'WORD_TIME',
  'UNCLOSED_WORD',
  'PARTIAL_WORD',
  'INDEX_LINE',
  'TIMING_LINE',
  'TEXT_LINE',
  'WEBVTT_LINE',
  'NOTE_LINE',
  'STYLE_LINE',
  'REGION_LINE',
  'SECTION_LINE',
  'FORMAT_LINE',
  'DIALOGUE_LINE',
  'COMMENT_LINE',
  'SEMICOLON_LINE',
  'PROPERTY_LINE',
  'OTHER_LINE'
};

Map<String, Object?> grammar(Map<String, dynamic> fixture) {
  final input = InputStream.fromString(fixture['source']);
  final lexErrors = Errors(), parseErrors = Errors();
  late final Lexer lexer;
  late final CommonTokenStream stream;
  late final Parser parser;
  late final ParserRuleContext Function() root;
  CommonTokenStream tokens(Lexer l) {
    l.removeErrorListeners();
    l.addErrorListener(lexErrors);
    stream = CommonTokenStream(l);
    stream.fill();
    return stream;
  }

  switch (fixture['format']) {
    case 'normal':
      final lex = normal_lex.LRCNormalLexer(input);
      lexer = lex;
      final p = normal_parse.LRCNormalParser(tokens(lex));
      parser = p;
      root = p.lrcFile;
      break;
    case 'enhanced':
      final lex = enhanced_lex.LRCEnhancedLexer(input);
      lexer = lex;
      final p = enhanced_parse.LRCEnhancedParser(tokens(lex));
      parser = p;
      root = p.lrcFile;
      break;
    case 'walaoke':
      final lex = walaoke_lex.WalaokeLexer(input);
      lexer = lex;
      final p = walaoke_parse.WalaokeParser(tokens(lex));
      parser = p;
      root = p.walaokeFile;
      break;
    case 'qrc':
      final lex = qrc_lex.QRCLexer(input);
      lexer = lex;
      final p = qrc_parse.QRCParser(tokens(lex));
      parser = p;
      root = p.qrcFile;
      break;
    case 'krc':
      final lex = krc_lex.KRCLexer(input);
      lexer = lex;
      final p = krc_parse.KRCParser(tokens(lex));
      parser = p;
      root = p.krcFile;
      break;
    case 'srt':
      final lex = srt_lex.SrtLexer(input);
      lexer = lex;
      final p = srt_parse.SrtParser(tokens(lex));
      parser = p;
      root = p.srtFile;
      break;
    case 'webvtt':
      final lex = webvtt_lex.VttLexer(input);
      lexer = lex;
      final p = webvtt_parse.VttParser(tokens(lex));
      parser = p;
      root = p.vttFile;
      break;
    case 'ass':
      final lex = ass_lex.AssLexer(input);
      lexer = lex;
      final p = ass_parse.AssParser(tokens(lex));
      parser = p;
      root = p.assFile;
      break;
    default:
      throw ArgumentError('Unknown format');
  }
  parser.removeErrorListeners();
  parser.addErrorListener(parseErrors);
  final tree = root();
  expect(stream.LA(1), Token.EOF,
      reason: "Generated root consumes the fixture.");
  final keep = {
    ...selectedRules,
    ...((fixture['watchRules'] as List?)?.whereType<String>() ??
        const <String>[])
  };
  final ruleSpans = <String, List<List<Object?>>>{},
      tokenSpans = <String, List<List<Object?>>>{};
  final grammarRecovery = <List<Object?>>[];
  void visit(ParserRuleContext n) {
    final key = parser.ruleNames[n.ruleIndex];
    final token = n.start;
    if (token != null) {
      final span = <Object?>[token.line, token.charPositionInLine, n.text];
      if (keep.contains(key)) (ruleSpans[key] ??= []).add(span);
      if (recovery.contains(key)) grammarRecovery.add([key, ...span]);
    }
    for (final child in n.children ?? const <ParseTree>[]) {
      if (child is ParserRuleContext) visit(child);
    }
  }

  visit(tree);
  for (final t in stream.getTokens()!) {
    final key = lexer.vocabulary.getSymbolicName(t.type);
    if (key != null && keepTokens.contains(key)) {
      (tokenSpans[key] ??= []).add([t.line, t.charPositionInLine, t.text]);
    }
  }
  return {
    'name': fixture['name'],
    'format': fixture['format'],
    'syntaxErrors': lexErrors.positions.length + parseErrors.positions.length,
    'errorLocations': {
      'lexer': lexErrors.positions,
      'parser': parseErrors.positions
    },
    'grammarRecovery': grammarRecovery,
    'ruleSpans': ruleSpans,
    'tokenSpans': tokenSpans
  };
}

List<Object?>? stamp(LyricsTimestamp? t) => t == null
    ? null
    : [
        t.line,
        t.column,
        t.raw,
        t.start?.inMicroseconds,
        t.duration?.inMicroseconds,
        t.offset?.inMicroseconds,
        t.flag
      ];

Map<String, Object?> snapshot(LyricsParseResult result) {
  final diagnostics =
      result.diagnostics.map((d) => [d.code, d.line, d.column]).toList();
  final metadata =
      result.metadata.map((m) => [m.line, m.column, m.key, m.value]).toList();
  final lines = result.lines
      .map((l) => {
            'line': l.line,
            'column': l.column,
            'text': l.text,
            'timestamps': l.timestamps.map(stamp).toList(),
            if (l.singer != null) 'singer': l.singer,
            if (l.attributes.isNotEmpty) 'attributes': l.attributes,
            if (l.segments.any((s) => s.timestamp != null))
              'segments':
                  l.segments.map((s) => [s.text, stamp(s.timestamp)]).toList()
          })
      .toList();
  return {
    'consumerDiagnostics': diagnostics,
    'consumerModel': {'metadata': metadata, 'lines': lines}
  };
}

Map<String, Object?> conversionSnapshot(String source, LyricsFormat format) {
  final converted = convertLyrics(source, from: format, to: format);
  return {
    'success': converted.isSuccess,
    'issues': converted.issues
        .map((i) => [
              i.code.toString().split('.').last,
              i.severity.toString().split('.').last,
              i.line,
              i.column
            ])
        .toList()
  };
}

LyricsFormat formatOf(Map<String, dynamic> fixture) => LyricsFormat.values
    .firstWhere((x) => x.toString() == 'LyricsFormat.' + fixture['format']);

void compareStrategies(
    String source, LyricsFormat format, LyricsParseResult full) {
  final combinations = <List<Object>>[
    [LyricsParseScope.all, LyricsMetadataStrategy.completeScan],
    [LyricsParseScope.lyricsOnly, LyricsMetadataStrategy.completeScan],
    [LyricsParseScope.metadataOnly, LyricsMetadataStrategy.completeScan],
    [LyricsParseScope.metadataOnly, LyricsMetadataStrategy.headerOnly]
  ];
  for (final pair in combinations) {
    final scope = pair[0] as LyricsParseScope;
    final metadataStrategy = pair[1] as LyricsMetadataStrategy;
    final document = scope == LyricsParseScope.all
        ? full
        : parseLyrics(source,
            format: format, scope: scope, metadataStrategy: metadataStrategy);
    final requested = parseLyrics(source,
        format: format,
        scope: scope,
        metadataStrategy: metadataStrategy,
        strategy: LyricsParseStrategy.recordLocal);
    expect(snapshot(requested), snapshot(document),
        reason:
            'Record-local request matches document mode for $scope / $metadataStrategy');
    if (scope == LyricsParseScope.metadataOnly) {
      expect(document.lines, isEmpty);
    } else if (scope == LyricsParseScope.lyricsOnly) {
      expect(document.metadata, isEmpty);
    }
    if (format != LyricsFormat.normal && format != LyricsFormat.enhanced) {
      expect(requested.strategy, LyricsParseStrategy.document,
          reason: 'Only normal and enhanced LRC use record-local parsing.');
    }
  }
}

void main() {
  final file = File('grammar/test/subtitle_cases.json');
  if (!file.existsSync()) {
    test('shared grammar fixture data', () {},
        skip: 'Run git submodule update --init --recursive');
    return;
  }
  final fixtures = (jsonDecode(file.readAsStringSync()) as List)
      .cast<Map<String, dynamic>>();
  test('shared fixture coverage and unique names', () {
    final formats =
        LyricsFormat.values.map((f) => f.toString().split('.').last).toSet();
    expect(fixtures.map((c) => c['format']).toSet(), formats);
    expect(
        fixtures.map((c) => [c['format'], c['name']].join('/')).toSet().length,
        fixtures.length);
    expect(
        fixtures
            .map((c) => jsonEncode([c['format'], c['source']]))
            .toSet()
            .length,
        fixtures.length);
    for (final format in formats) {
      final group = fixtures.where((c) => c['format'] == format);
      expect(group.map((c) => c['category']).toSet(),
          containsAll(['positive', 'boundary', 'negative']),
          reason: format);
    }
  });

  for (final fixture in fixtures) {
    test([fixture['format'], fixture['category'], fixture['name']].join(' / '),
        () {
      final source = fixture['source'] as String;
      final direct = grammar(fixture);
      expect(fixture['valid'], fixture['syntaxErrors'] == 0);
      for (final field in [
        'syntaxErrors',
        'errorLocations',
        'grammarRecovery',
        'ruleSpans',
        'tokenSpans'
      ]) {
        expect(direct[field], fixture[field],
            reason: 'Generated grammar: $field');
      }
      final rule = fixture['rule'];
      if (rule != null) {
        final spans = direct['ruleSpans'] as Map<String, List<List<Object?>>>;
        expect(spans[rule]?.length ?? 0, fixture['count']);
      }
      final format = formatOf(fixture);
      final full = parseLyrics(source, format: format);
      final actual = snapshot(full);
      expect(actual['consumerDiagnostics'], fixture['consumerDiagnostics']);
      expect(actual['consumerModel'], fixture['consumerModel']);
      if (fixture.containsKey('consumerConversion')) {
        expect(
            conversionSnapshot(source, format), fixture['consumerConversion']);
      }
      compareStrategies(source, format, full);
    });
  }
}
