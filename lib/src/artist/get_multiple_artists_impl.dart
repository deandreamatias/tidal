import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/artist/artists_multi_document.dart';

/// Fetches multiple artists by their IDs from the TIDAL API.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// [ids] is the list of artist IDs to fetch.
/// {@macro tidal.param.countryCode}
Future<ArtistsMultiResourceDataDocument> getMultipleArtistsImpl(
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
    Uri.parse('$tidalBaseUrl/artists?${queryParams.toQueryString()}'),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: ArtistsMultiResourceDataDocument.fromJson,
  );
}
