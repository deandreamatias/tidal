import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/album/get_albums_by_barcode_id_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';

void main() {
  group('Given a barcode id', () {
    test('Should return an AlbumsMultiResourceDataDocument', () async {
      // Arrange
      String actualUrl = '';
      final client = MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": [
    {
      "id": "75413011",
      "type": "albums",
      "attributes": {
        "title": "4:44",
        "barcodeId": "00854242007552",
        "duration": "PT46M17S",
        "releaseDate": "2017-06-30",
        "explicit": true,
        "copyright": {"text": "(p)(c) 2017 S. CARTER ENTERPRISES, LLC."},
        "popularity": 0.8,
        "availability": ["STREAM"],
        "mediaTags": ["HIRES_LOSSLESS"],
        "albumType": "ALBUM",
        "numberOfVolumes": 1,
        "numberOfItems": 13
      },
      "relationships": {
        "artists": {
          "data": [{"id": "7804", "type": "artists"}]
        }
      },
      "links": {"self": "/albums/75413011"}
    }
  ],
  "links": {"self": "/albums"},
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
      final barcodeId = '00854242007552';
      const expectedUrl =
          'https://openapi.tidal.com/v2/albums?filter%5BbarcodeId%5D=00854242007552&countryCode=US&include=artists';

      // Act
      final result = await getAlbumsByBarcodeIdImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        barcodeId: barcodeId,
        countryCode: 'US',
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result.data.length, 1);
      expect(result.data.first.id, '75413011');
      expect(result.data.first.type, 'albums');
      expect(result.data.first.attributes?.title, '4:44');
      expect(result.included, isNotNull);
      expect(result.included!.length, 1);
    });
  });
}
