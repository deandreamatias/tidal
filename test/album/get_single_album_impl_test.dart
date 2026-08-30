import 'package:http/http.dart';
import 'package:test/test.dart';
import 'package:tidal/src/album/get_single_album_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:http/testing.dart' as http_testing;

void main() {
  group('Given an album id and a country code', () {
    test(
      'Should return an AlbumsSingleResourceDataDocument when status code is 200',
      () async {
        // Arrange
        String actualUrl = '';
        final client = http_testing.MockClient((request) async {
          actualUrl = request.url.toString();
          return Response('''{
  "data": {
    "id": "234815507",
    "type": "albums",
    "attributes": {
      "title": "Drill Music in Zion",
      "barcodeId": "196626707819",
      "duration": "PT40M57S",
      "releaseDate": "2022-06-24",
      "explicit": true,
      "copyright": {"text": "(C) 2022 1st and 15th Too marketed and distributed by Thirty Tigers"},
      "popularity": 0.75,
      "availability": ["STREAM"],
      "mediaTags": ["HIRES_LOSSLESS"],
      "albumType": "ALBUM",
      "numberOfVolumes": 1,
      "numberOfItems": 10
    },
    "relationships": {
      "artists": {
        "data": [{"id": "15356", "type": "artists"}]
      }
    },
    "links": {"self": "/albums/234815507"}
  },
  "links": {"self": "/albums/234815507"},
  "included": [
    {
      "id": "15356",
      "type": "artists",
      "attributes": {"name": "Lupe Fiasco", "popularity": 0.7}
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
        const id = '234815507';
        const countryCode = 'US';
        const expectedUrl =
            'https://openapi.tidal.com/v2/albums/234815507?countryCode=US&include=artists';

        // Act
        final result = await getSingleAlbumImpl(
          client,
          tidalAuthToken: tidalAuthToken,
          id: id,
          countryCode: countryCode,
        );

        // Assert
        expect(actualUrl, expectedUrl);
        expect(result.data.id, '234815507');
        expect(result.data.type, 'albums');
        expect(result.data.attributes?.title, 'Drill Music in Zion');
        expect(result.included, isNotNull);
        expect(result.included!.length, 1);
      },
    );
  });
}
