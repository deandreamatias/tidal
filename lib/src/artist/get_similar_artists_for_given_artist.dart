import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/artist/artists_multi_relationship_document.dart';

/// Fetches similar artist relationships for a given artist.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// {@macro tidal.param.id}
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.cursor}
Future<ArtistsMultiRelationshipDataDocument>
    getSimilarArtistsForGivenArtistImpl(
  http.Client client, {
  required TidalAuthToken tidalAuthToken,
  required String id,
  required String countryCode,
  String? cursor,
}) async {
  final queryParams = QueryParams()
    ..add('countryCode', countryCode)
    ..addCursor(cursor);

  final response = await client.get(
    Uri.parse(
      '$tidalBaseUrl/artists/$id/relationships/similarArtists?${queryParams.toQueryString()}',
    ),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: ArtistsMultiRelationshipDataDocument.fromJson,
  );
}
