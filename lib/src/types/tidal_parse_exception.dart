/// Thrown when a response body cannot be parsed into a model.
///
/// Wraps the parsing error message so that network callers do not depend on
/// the underlying parsing implementation.
class TidalParseException implements Exception {
  /// The human-readable description of the parsing failure.
  final String message;

  const TidalParseException(this.message);

  @override
  String toString() => 'TidalParseException: $message';
}
