part of 'lyrics.dart';

/// Typed convenience view of LRC-family metadata. The original ordered records
/// are preserved, including duplicate and unknown keys. String values are
/// never trimmed or reinterpreted; only the two documented duration fields
/// are converted. Standard getters use the last case-insensitive occurrence,
/// as an ordinary map parser does for duplicate tags.
class LyricsMetadataView {
  final List<LyricsMetadata> entries;

  LyricsMetadataView(Iterable<LyricsMetadata> entries)
      : entries = List.unmodifiable(entries);

  /// All original values of an exact key, in source order.
  Iterable<String> values(String key) =>
      entries.where((entry) => entry.key == key).map((entry) => entry.value);

  /// Last raw value of an exact key, or null.
  String? rawValue(String key) {
    for (final entry in entries.reversed) {
      if (entry.key == key) return entry.value;
    }
    return null;
  }

  String? _known(String key) {
    for (final entry in entries.reversed) {
      if (entry.key.toLowerCase() == key) return entry.value;
    }
    return null;
  }

  String? get title => _known('ti');
  String? get artist => _known('ar');
  String? get album => _known('al');
  String? get author => _known('au');
  String? get lyricist => _known('lr');
  String? get creator => _known('by');
  String? get tool => _known('re') ?? _known('tool');
  String? get version => _known('ve');
  String? get comment => _known('#');

  /// Track duration from a valid mm:ss tag, optionally with a fractional
  /// seconds extension. Invalid or missing values return null.
  Duration? get length => _parseMetadataLength(_known('length'));

  /// Signed milliseconds as written; not applied to any timestamps.
  Duration? get offset => _parseMetadataOffset(_known('offset'));
}

// Keep conversions within exact integer range on Dart VM and JavaScript.
const _maxMetadataMicroseconds = 9007199254740991;
final _lengthPattern = RegExp(r'^([0-9]+):([0-9]{1,2})(?:\.([0-9]{1,6}))?$');

Duration? _parseMetadataLength(String? raw) {
  if (raw == null) return null;
  final match = _lengthPattern.firstMatch(raw.trim());
  if (match == null) return null;
  final minutes = int.tryParse(match[1]!);
  final seconds = int.tryParse(match[2]!);
  final micros = int.parse((match[3] ?? '').padRight(6, '0'));
  if (minutes == null ||
      seconds == null ||
      seconds >= 60 ||
      minutes > _maxMetadataMicroseconds ~/ 60000000) return null;
  final subtotal = minutes * 60000000 + seconds * 1000000 + micros;
  return subtotal <= _maxMetadataMicroseconds
      ? Duration(microseconds: subtotal)
      : null;
}

Duration? _parseMetadataOffset(String? raw) {
  if (raw == null || !_integer.hasMatch(raw.trim())) return null;
  final ms = int.tryParse(raw.trim());
  final limit = _maxMetadataMicroseconds ~/ 1000;
  if (ms == null || ms > limit || ms < -limit) return null;
  return Duration(milliseconds: ms);
}
