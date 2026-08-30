import 'package:http/http.dart';
import 'package:test/test.dart';
import 'package:tidal/src/artist/get_similar_artists_for_given_artist.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:http/testing.dart' as http_testing;
import 'package:tidal/src/types/artist/artists_multi_relationship_document.dart';

void main() {
  group('Given an artist id and a country code', () {
    test('Should return an ArtistsMultiRelationshipDataDocument', () async {
      // Arrange
      String actualUrl = '';
      final client = http_testing.MockClient((request) async {
        actualUrl = request.url.toString();
        return Response(
          '{"data": [{"id": "251380836", "type": "artists", "attributes": {}, "relationships": {}, "links": {"self": "/artists/251380836"}}], "links": {"self": "/artists/234815507/relationships/similarArtists"}}',
          200,
        );
      });
      final tidalAuthToken = TidalAuthToken(
        accessToken: 'accessToken',
        tokenType: 'tokenType',
        expiresIn: 86400,
        createdAt: DateTime(2023),
      );
      const id = '234815507';
      const countryCode = 'US';
      const expectedUrl =
          'https://openapi.tidal.com/v2/artists/234815507/relationships/similarArtists?countryCode=US';

      // Act
      final result = await getSimilarArtistsForGivenArtistImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        id: id,
        countryCode: countryCode,
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result, isA<ArtistsMultiRelationshipDataDocument>());
      expect(result.data, hasLength(1));
      expect(result.data.first.id, '251380836');
      expect(result.data.first.type, 'artists');
    });
  });
}
