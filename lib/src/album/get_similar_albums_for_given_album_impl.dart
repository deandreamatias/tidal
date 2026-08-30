import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/album/albums_multi_relationship_document.dart';

/// Fetches similar album relationships for a given album.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// {@macro tidal.param.id}
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.cursor}
Future<AlbumsMultiRelationshipDataDocument>
    getSimilarAlbumsForGivenAlbumImpl(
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
      '$tidalBaseUrl/albums/$id/relationships/similarAlbums?${queryParams.toQueryString()}',
    ),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: AlbumsMultiRelationshipDataDocument.fromJson,
  );
}
