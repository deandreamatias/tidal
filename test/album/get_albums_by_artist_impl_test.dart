import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/album/get_albums_by_artist_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';

void main() {
  group('Given an artist id and a country code', () {
    test('Should return an AlbumsMultiResourceDataDocument', () async {
      // Arrange
      String actualUrl = '';
      final client = MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": [
    {
      "id": "304761400",
      "type": "albums",
      "attributes": {
        "title": "Roc-A-Fella Y'all",
        "barcodeId": "197189404849",
        "duration": "PT5M0S",
        "releaseDate": "2023-07-21",
        "explicit": true,
        "copyright": {"text": "(C) 2023 1st and 15th Too marketed and distributed by Thirty Tigers"},
        "popularity": 0.5,
        "availability": ["STREAM"],
        "mediaTags": ["HIRES_LOSSLESS", "LOSSLESS"],
        "albumType": "SINGLE",
        "numberOfVolumes": 1,
        "numberOfItems": 1
      },
      "relationships": {
        "artists": {
          "data": [{"id": "15356", "type": "artists"}]
        }
      },
      "links": {"self": "/albums/304761400"}
    }
  ],
  "links": {"self": "/artists/15356/relationships/albums"},
  "included": [
    {
      "id": "304761400",
      "type": "albums",
      "attributes": {"title": "Roc-A-Fella Y'all", "popularity": 0.5}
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
      const artistId = '15356';
      const countryCode = 'US';
      const expectedUrl =
          'https://openapi.tidal.com/v2/artists/15356/relationships/albums?countryCode=US&include=albums';

      // Act
      final result = await getAlbumsByArtistImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        artistId: artistId,
        countryCode: countryCode,
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result.data.length, 1);
      expect(result.data.first.id, '304761400');
      expect(result.data.first.type, 'albums');
      expect(result.data.first.attributes?.title, "Roc-A-Fella Y'all");
      expect(result.included, isNotNull);
      expect(result.included!.length, 1);
    });
  });
}
