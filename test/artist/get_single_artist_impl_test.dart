import 'package:http/http.dart';
import 'package:test/test.dart';
import 'package:tidal/src/artist/get_single_artist_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:http/testing.dart' as http_testing;
import 'package:tidal/src/types/artist/artists_single_document.dart';

void main() {
  group('Given a getSingleArtistImpl function', () {
    test(
      'Should return an ArtistsSingleResourceDataDocument when status code is 200',
      () async {
        // Arrange
        String actualUrl = '';
        final client = http_testing.MockClient((request) async {
          actualUrl = request.url.toString();
          return Response(
            '{"data": {"id": "7804", "type": "artists", "attributes": {"name": "JAY Z", "popularity": 0.8}, "relationships": {}, "links": {"self": "/artists/7804"}}, "links": {"self": "/artists/7804"}}',
            200,
          );
        });
        final tidalAuthToken = TidalAuthToken(
          accessToken: 'accessToken',
          tokenType: 'tokenType',
          expiresIn: 86400,
          createdAt: DateTime(2023),
        );
        const id = '7804';
        const countryCode = 'US';
        const expectedUrl =
            'https://openapi.tidal.com/v2/artists/7804?countryCode=US&include=';

        // Act
        final result = await getSingleArtistImpl(
          client,
          tidalAuthToken: tidalAuthToken,
          id: id,
          countryCode: countryCode,
        );

        // Assert
        expect(actualUrl, expectedUrl);
        expect(result, isA<ArtistsSingleResourceDataDocument>());
        expect(result.data.id, '7804');
        expect(result.data.type, 'artists');
        expect(result.data.attributes?.name, 'JAY Z');
        expect(result.data.attributes?.popularity, 0.8);
      },
    );
  });
}
