/// Shared key grammar for the five decoded LRC-family formats. Numeric-only
/// ASCII keys are reserved for timestamp candidates. Leading dots, separator
/// delimiters, whitespace and Unicode control/unassigned characters are reserved.
const metadataKeyPattern =
    r'[0-9]*[^0-9.\p{Z}\p{C}\[\]:<>(),"][^\p{Z}\p{C}\[\]:<>(),"]*';
