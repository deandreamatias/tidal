import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

/// The source location of a JSON:API error.
class TidalApiErrorSource extends Equatable {
  /// The query parameter that caused the error.
  final String? parameter;

  /// A JSON Pointer [RFC 6901] to the value in the request document.
  final String? pointer;

  /// The header that caused the error.
  final String? header;

  const TidalApiErrorSource({this.parameter, this.pointer, this.header});

  factory TidalApiErrorSource.fromJson(Map<String, dynamic> json) {
    return TidalApiErrorSource(
      parameter: pick(json, 'parameter').asStringOrNull(),
      pointer: pick(json, 'pointer').asStringOrNull(),
      header: pick(json, 'header').asStringOrNull(),
    );
  }

  @override
  List<Object?> get props => [parameter, pointer, header];
}

/// A single error from the JSON:API error document.
///
/// See also:
///
/// - [TidalApiErrorSource], the source location of the error.
/// - [TidalApiErrorDocument], the document containing this error.
class TidalApiError extends Equatable {
  /// A unique identifier for this particular occurrence of the error.
  final String? id;

  /// The HTTP status code applicable to this error.
  final String? status;

  /// A machine-readable error code.
  final String code;

  /// A human-readable description of the error.
  final String detail;

  /// The source location of the error, if available.
  final TidalApiErrorSource? source;

  const TidalApiError({
    this.id,
    this.status,
    required this.code,
    required this.detail,
    this.source,
  });

  factory TidalApiError.fromJson(Map<String, dynamic> json) {
    return TidalApiError(
      id: pick(json, 'id').asStringOrNull(),
      status: pick(json, 'status').asStringOrNull(),
      code: pick(json, 'code').required().asStringOrThrow(),
      detail: pick(json, 'detail').required().asStringOrThrow(),
      source: pick(json, 'source').letOrNull(
        (it) => TidalApiErrorSource.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [id, status, code, detail, source];
}

/// A JSON:API error document containing one or more errors.
///
/// See also:
///
/// - [TidalApiError], a single error within this document.
class TidalApiErrorDocument extends Equatable {
  /// The list of errors returned by the API.
  final List<TidalApiError> errors;

  const TidalApiErrorDocument({required this.errors});

  factory TidalApiErrorDocument.fromJson(Map<String, dynamic> json) {
    return TidalApiErrorDocument(
      errors: pick(json, 'errors').asListOrEmpty(
        (it) => TidalApiError.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [errors];
}
