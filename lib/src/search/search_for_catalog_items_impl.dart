import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/search/search_results_single_document.dart';

/// Searches the TIDAL catalog for matching albums, artists, tracks, and videos.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// [query] is the search query string.
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.include}
Future<SearchResultsSingleResourceDataDocument> searchForCatalogItemsImpl(
  http.Client client, {
  required TidalAuthToken tidalAuthToken,
  required String query,
  required String countryCode,
  List<String> include = const ['albums', 'artists', 'tracks', 'videos'],
}) async {
  final queryParams = QueryParams()
    ..add('countryCode', countryCode)
    ..addInclude(include);

  final response = await client.get(
    Uri.parse(
      '$tidalBaseUrl/searchResults/${Uri.encodeComponent(query)}?${queryParams.toQueryString()}',
    ),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: SearchResultsSingleResourceDataDocument.fromJson,
  );
}
