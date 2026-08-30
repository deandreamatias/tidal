import 'package:test/test.dart';
import 'package:http/http.dart';
import 'package:tidal/src/artist/get_multiple_artists_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:http/testing.dart' as http_testing;
import 'package:tidal/src/types/artist/artists_multi_document.dart';

void main() {
  group('Given a list of artist ids', () {
    test(
      'Should return an ArtistsMultiResourceDataDocument when status code is 200',
      () async {
        // Arrange
        String actualUrl = '';
        final client = http_testing.MockClient((request) async {
          actualUrl = request.url.toString();
          return Response(
            '{"data": [{"id": "7804", "type": "artists", "attributes": {"name": "JAY Z", "popularity": 0.8}, "relationships": {}, "links": {"self": "/artists/7804"}}], "links": {"self": "/artists"}}',
            200,
          );
        });
        final tidalAuthToken = TidalAuthToken(
          accessToken: 'accessToken',
          tokenType: 'tokenType',
          expiresIn: 86400,
          createdAt: DateTime(2023),
        );
        const ids = ['7804'];
        const countryCode = 'US';
        const expectedUrl =
            'https://openapi.tidal.com/v2/artists?filter%5Bid%5D=7804&countryCode=US';

        // Act
        final result = await getMultipleArtistsImpl(
          client,
          tidalAuthToken: tidalAuthToken,
          ids: ids,
          countryCode: countryCode,
        );

        // Assert
        expect(actualUrl, expectedUrl);
        expect(result, isA<ArtistsMultiResourceDataDocument>());
        expect(result.data, hasLength(1));
        expect(result.data.first.id, '7804');
        expect(result.data.first.type, 'artists');
        expect(result.data.first.attributes?.name, 'JAY Z');
        expect(result.data.first.attributes?.popularity, 0.8);
      },
    );
  });
}
