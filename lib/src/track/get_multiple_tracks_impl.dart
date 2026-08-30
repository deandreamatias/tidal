import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/track/tracks_multi_document.dart';

/// Fetches multiple tracks by their IDs from the TIDAL API.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// [ids] is the list of track IDs to fetch.
/// {@macro tidal.param.countryCode}
Future<TracksMultiResourceDataDocument> getMultipleTracksImpl(
  http.Client client, {
  required TidalAuthToken tidalAuthToken,
  required List<String> ids,
  required String countryCode,
}) async {
  final queryParams = QueryParams()..add('countryCode', countryCode);
  for (final id in ids) {
    queryParams.addFilter('id', id);
  }

  final response = await client.get(
    Uri.parse('$tidalBaseUrl/tracks?${queryParams.toQueryString()}'),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: TracksMultiResourceDataDocument.fromJson,
  );
}
