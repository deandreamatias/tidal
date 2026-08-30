import 'package:equatable/equatable.dart';

/// An error returned by the TIDAL API.
class TidalErrorItem extends Equatable {
  /// The error category.
  final String category;

  /// A machine-readable error code.
  final String code;

  /// A human-readable description of the error.
  final String detail;

  const TidalErrorItem({
    required this.category,
    required this.code,
    required this.detail,
  });

  TidalErrorItem.fromJson(Map<String, dynamic> json)
    : category = json['category'] ?? '',
      code = json['code'] ?? '',
      detail = json['detail'] ?? '';

  @override
  List<Object?> get props => [category, code, detail];
}

/// A 400 Bad Request error with the offending field name.
///
/// See also:
///
/// - [TidalErrorItem], the base error class.
class BadRequestTidalErrorItem extends TidalErrorItem {
  /// The request field that caused the error.
  final String field;

  const BadRequestTidalErrorItem({
    required this.field,
    required super.code,
    required super.category,
    required super.detail,
  });

  BadRequestTidalErrorItem.fromJson(super.json)
    : field = json['field'] ?? '',
      super.fromJson();

  @override
  List<Object?> get props => [...super.props, field];
}

/// A wrapper for a list of TIDAL API errors.
class TidalError<T extends TidalErrorItem> extends Equatable {
  /// The errors returned by the API.
  final List<T> errors;

  const TidalError({required this.errors});

  @override
  List<Object?> get props => [errors];
}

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
      parameter: json['parameter'] as String?,
      pointer: json['pointer'] as String?,
      header: json['header'] as String?,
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
      id: json['id'] as String?,
      status: json['status'] as String?,
      code: json['code'] as String? ?? '',
      detail: json['detail'] as String? ?? '',
      source: json['source'] != null
          ? TidalApiErrorSource.fromJson(json['source'] as Map<String, dynamic>)
          : null,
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
    final errorsList =
        (json['errors'] as List<dynamic>?)
            ?.map((e) => TidalApiError.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    return TidalApiErrorDocument(errors: errorsList);
  }

  @override
  List<Object?> get props => [errors];
}
