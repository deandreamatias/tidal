import 'package:http/http.dart';
import 'package:test/test.dart';
import 'package:tidal/src/album/get_similar_albums_for_given_album_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:http/testing.dart' as http_testing;

void main() {
  group('Given an album id and a country code', () {
    test('Should return an AlbumsMultiRelationshipDataDocument', () async {
      // Arrange
      String actualUrl = '';
      final client = http_testing.MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": [
    {"id": "251380836", "type": "albums"}
  ],
  "links": {"self": "/albums/234815507/relationships/similarAlbums"}
}''', 200);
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
          'https://openapi.tidal.com/v2/albums/234815507/relationships/similarAlbums?countryCode=US';

      // Act
      final result = await getSimilarAlbumsForGivenAlbumImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        id: id,
        countryCode: countryCode,
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result.data.length, 1);
      expect(result.data.first.id, '251380836');
      expect(result.data.first.type, 'albums');
    });
  });
}
