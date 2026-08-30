import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/track/tracks_multi_relationship_document.dart';

/// Fetches similar track relationships for a given track.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// {@macro tidal.param.id}
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.cursor}
Future<TracksMultiRelationshipDataDocument>
    getSimilarTracksForGivenTrackImpl(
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
      '$tidalBaseUrl/tracks/$id/relationships/similarTracks?${queryParams.toQueryString()}',
    ),
    headers: {
      ...tidalAcceptHeader,
      ...tidalContentTypeHeader,
      ...tidalAuthToken.header,
    },
  );

  return handleHttpResponse(
    response: response,
    onSuccessfulResponse: TracksMultiRelationshipDataDocument.fromJson,
  );
}
