import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/video/videos_single_document.dart';

/// Fetches a single video by its ID from the TIDAL API.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// {@macro tidal.param.id}
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.include}
Future<VideosSingleResourceDataDocument> getSingleVideoImpl(
  http.Client client, {
  required TidalAuthToken tidalAuthToken,
  required String id,
  required String countryCode,
  List<String> include = const ['artists', 'albums'],
}) async {
  final queryParams = QueryParams()
    ..add('countryCode', countryCode)
    ..addInclude(include);

  final response = await client.get(
    Uri.parse('$tidalBaseUrl/videos/$id?${queryParams.toQueryString()}'),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: VideosSingleResourceDataDocument.fromJson,
  );
}
