import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/artist/artists_single_document.dart';

/// Fetches a single artist by their ID from the TIDAL API.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// {@macro tidal.param.id}
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.include}
Future<ArtistsSingleResourceDataDocument> getSingleArtistImpl(
  http.Client client, {
  required TidalAuthToken tidalAuthToken,
  required String id,
  required String countryCode,
  List<String> include = const [],
}) async {
  final queryParams = QueryParams()
    ..add('countryCode', countryCode)
    ..addInclude(include);

  final response = await client.get(
    Uri.parse('$tidalBaseUrl/artists/$id?${queryParams.toQueryString()}'),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: ArtistsSingleResourceDataDocument.fromJson,
  );
}
