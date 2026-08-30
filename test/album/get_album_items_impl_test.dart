import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/album/get_album_items_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';

void main() {
  group('Given an album id and a country code', () {
    test('Should return a TracksMultiResourceDataDocument', () async {
      // Arrange
      String actualUrl = '';
      final client = MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": [
    {
      "id": "75413012",
      "type": "tracks",
      "attributes": {
        "title": "Kill Jay Z",
        "duration": "PT2M58S",
        "trackNumber": 1,
        "volumeNumber": 1,
        "isrc": "QMJMT1701229",
        "copyright": {"text": "(p)(c) 2017 S. CARTER ENTERPRISES, LLC."},
        "explicit": true,
        "popularity": 0.6,
        "availability": ["STREAM"]
      },
      "relationships": {
        "artists": {
          "data": [{"id": "7804", "type": "artists"}]
        }
      },
      "links": {"self": "/tracks/75413012"}
    }
  ],
  "links": {"self": "/albums/75413011/relationships/items"},
  "included": [
    {
      "id": "7804",
      "type": "artists",
      "attributes": {"name": "JAY Z", "popularity": 0.8}
    }
  ]
}''', 200);
      });
      final tidalAuthToken = TidalAuthToken(
        accessToken: 'accessToken',
        tokenType: 'tokenType',
        expiresIn: 86400,
        createdAt: DateTime(2023),
      );
      const albumId = '75413011';
      const countryCode = 'US';
      const expectedUrl =
          'https://openapi.tidal.com/v2/albums/75413011/relationships/items?countryCode=US';

      // Act
      final result = await getAlbumItemsImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        albumId: albumId,
        countryCode: countryCode,
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result.data.length, 1);
      expect(result.data.first.id, '75413012');
      expect(result.data.first.type, 'tracks');
      expect(result.data.first.attributes?.title, 'Kill Jay Z');
      expect(result.included, isNotNull);
      expect(result.included!.length, 1);
    });
  });
}
