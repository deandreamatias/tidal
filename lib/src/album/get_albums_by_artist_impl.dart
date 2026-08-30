import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/album/albums_multi_document.dart';

/// Fetches albums associated with an artist via the relationship endpoint.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// [artistId] is the unique identifier of the artist.
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.include}
/// {@macro tidal.param.cursor}
Future<AlbumsMultiResourceDataDocument> getAlbumsByArtistImpl(
  http.Client client, {
  required TidalAuthToken tidalAuthToken,
  required String artistId,
  required String countryCode,
  List<String> include = const ['artists'],
  String? cursor,
}) async {
  final queryParams = QueryParams()
    ..add('countryCode', countryCode)
    ..addInclude(include)
    ..addCursor(cursor);

  final response = await client.get(
    Uri.parse(
      '$tidalBaseUrl/artists/$artistId/relationships/albums?${queryParams.toQueryString()}',
    ),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: AlbumsMultiResourceDataDocument.fromJson,
  );
}
