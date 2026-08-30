import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:tidal/src/types/video/videos_single_document.dart';
import 'package:tidal/src/video/get_single_video_impl.dart';

void main() {
  group('Given a video id and a country code', () {
    test('Should return a single video document', () async {
      // Arrange
      String actualUrl = '';
      final client = MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": {
    "id": "75623239",
    "type": "videos",
    "attributes": {
      "title": "Kill Jay Z",
      "version": "Kill Jay Z",
      "isrc": "TIDAL2274",
      "duration": "PT0M30S",
      "copyright": {"text": "(p)(c) 2017 S. CARTER ENTERPRISES, LLC. MARKETED BY ROC NATION & DISTRIBUTED BY ROC NATION/UMG RECORDINGS INC."},
      "explicit": true,
      "popularity": 0.90,
      "releaseDate": "2017-06-27",
      "imageLinks": [
        {
          "href": "https://resources.tidal.com/images/717dfdae/beb0/4aea/a553/a70064c30386/80x80.jpg",
          "meta": {"width": 80, "height": 80}
        }
      ]
    },
    "relationships": {
      "artists": {
        "data": [{"id": "7804", "type": "artists"}]
      },
      "albums": {
        "data": [{"id": "75413011", "type": "albums"}]
      }
    }
  },
  "included": [
    {
      "id": "7804",
      "type": "artists",
      "attributes": {"name": "JAY Z"}
    },
    {
      "id": "75413011",
      "type": "albums",
      "attributes": {"title": "4:44"}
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
      const id = '75623239';
      const countryCode = 'US';
      const expectedUrl =
          'https://openapi.tidal.com/v2/videos/75623239?countryCode=US&include=artists%2Calbums';

      final expectedResult = VideosSingleResourceDataDocument.fromJson({
        'data': {
          'id': '75623239',
          'type': 'videos',
          'attributes': {
            'title': 'Kill Jay Z',
            'version': 'Kill Jay Z',
            'isrc': 'TIDAL2274',
            'duration': 'PT0M30S',
            'copyright': {
              'text':
                  '(p)(c) 2017 S. CARTER ENTERPRISES, LLC. MARKETED BY ROC NATION & DISTRIBUTED BY ROC NATION/UMG RECORDINGS INC.',
            },
            'explicit': true,
            'popularity': 0.90,
            'releaseDate': '2017-06-27',
            'imageLinks': [
              {
                'href':
                    'https://resources.tidal.com/images/717dfdae/beb0/4aea/a553/a70064c30386/80x80.jpg',
                'meta': {'width': 80, 'height': 80},
              },
            ],
          },
          'relationships': {
            'artists': {
              'data': [
                {'id': '7804', 'type': 'artists'},
              ],
            },
            'albums': {
              'data': [
                {'id': '75413011', 'type': 'albums'},
              ],
            },
          },
        },
        'included': [
          {
            'id': '7804',
            'type': 'artists',
            'attributes': {'name': 'JAY Z'},
          },
          {
            'id': '75413011',
            'type': 'albums',
            'attributes': {'title': '4:44'},
          },
        ],
      });

      // Act
      final result = await getSingleVideoImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        id: id,
        countryCode: countryCode,
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result.data, expectedResult.data);
      expect(result.included, expectedResult.included);
    });
  });
}
