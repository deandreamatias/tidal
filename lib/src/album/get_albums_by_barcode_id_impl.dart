import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../commons/handle_http_response.dart';
import '../commons/query_params.dart';
import '../commons/tidal_api_config.dart';
import '../types/album/albums_multi_document.dart';

/// Fetches albums matching a barcode identifier.
///
/// {@macro tidal.response.jsonApiDoc}
///
/// [client] is the HTTP client used to make the request.
/// [tidalAuthToken] is the authentication token for the TIDAL API.
/// [barcodeId] is the barcode (EAN/UPC) to search for.
/// {@macro tidal.param.countryCode}
/// {@macro tidal.param.include}
Future<AlbumsMultiResourceDataDocument> getAlbumsByBarcodeIdImpl(
  http.Client client, {
  required TidalAuthToken tidalAuthToken,
  required String barcodeId,
  required String countryCode,
  List<String> include = const ['artists'],
}) async {
  final queryParams = QueryParams()
    ..add('countryCode', countryCode)
    ..addInclude(include)
    ..addFilter('barcodeId', barcodeId);

  final response = await client.get(
    Uri.parse('$tidalBaseUrl/albums?${queryParams.toQueryString()}'),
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
