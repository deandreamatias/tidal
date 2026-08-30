import 'dart:convert';

import 'package:http/http.dart' as http;

import '../types/tidal_error.dart';

/// Decodes an HTTP response and delegates to the appropriate handler.
///
/// If the response status code is 400 or above, a [TidalError] is thrown.
/// Otherwise, [onSuccessfulResponse] is called with the decoded JSON.
T handleHttpResponse<T>({
  /// The HTTP response to decode.
  required http.Response response,

  /// Called with the decoded JSON body when the response is successful.
  required T Function(Map<String, dynamic> json) onSuccessfulResponse,
}) {
  final json = jsonDecode(response.body) as Map<String, dynamic>;

  if (response.statusCode >= 400) {
    if (json.containsKey('errors')) {
      final errorDoc = TidalApiErrorDocument.fromJson(json);
      if (errorDoc.errors.isNotEmpty) {
        final firstError = errorDoc.errors.first;
        if (response.statusCode == 400) {
          throw TidalError(
            errors: [
              BadRequestTidalErrorItem(
                field: firstError.source?.parameter ?? '',
                code: firstError.code,
                category: firstError.status ?? '',
                detail: firstError.detail,
              ),
            ],
          );
        }
      }
      throw TidalError(
        errors: errorDoc.errors
            .map(
              (e) => TidalErrorItem(
                category: e.status ?? '',
                code: e.code,
                detail: e.detail,
              ),
            )
            .toList(),
      );
    }

    if (response.statusCode == 400) {
      final errors =
          (json["errors"] as List<dynamic>?)
              ?.map((e) => BadRequestTidalErrorItem.fromJson(e))
              .toList() ??
          [];
      throw TidalError(errors: errors);
    }

    final errors =
        (json["errors"] as List<dynamic>?)
            ?.map((e) => TidalErrorItem.fromJson(e))
            .toList() ??
        [];
    throw TidalError(errors: errors);
  }

  return onSuccessfulResponse(json);
}
