import 'dart:convert';

import 'package:deep_pick/deep_pick.dart';
import 'package:http/http.dart' as http;

import '../types/tidal_error.dart';
import '../types/tidal_parse_exception.dart';

/// Decodes an HTTP response and delegates to the appropriate handler.
///
/// If the response status code is 400 or above, a [TidalApiErrorDocument] is
/// thrown. Otherwise, [onSuccessfulResponse] is called with the decoded JSON.
T handleHttpResponse<T>({
  /// The HTTP response to decode.
  required http.Response response,

  /// Called with the decoded JSON body when the response is successful.
  required T Function(Map<String, dynamic> json) onSuccessfulResponse,
}) {
  try {
    final json = jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode >= 400) {
      throw TidalApiErrorDocument.fromJson(json);
    }

    return onSuccessfulResponse(json);
  } on PickException catch (e) {
    throw TidalParseException(e.message);
  }
}
