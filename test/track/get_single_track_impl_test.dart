import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:tidal/src/track/get_single_track_impl.dart';
import 'package:tidal/src/types/track/tracks_single_document.dart';

void main() {
  group('Given a track id and a country code', () {
    test('Should return a single track document', () async {
      // Arrange
      String actualUrl = '';
      final client = MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": {
    "id": "75413012",
    "type": "tracks",
    "attributes": {
      "title": "Kill Jay Z",
      "version": "Deluxe Edition",
      "isrc": "QMJMT1701229",
      "duration": "PT2M58S",
      "copyright": {"text": "(p)(c) 2017 S. CARTER ENTERPRISES, LLC. MARKETED BY ROC NATION & DISTRIBUTED BY ROC NATION/UMG RECORDINGS INC."},
      "explicit": true,
      "popularity": 0.85,
      "mediaTags": ["HIRES_LOSSLESS"],
      "key": "CSharp",
      "keyScale": "MAJOR"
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
      const id = '75413012';
      const countryCode = 'US';
      const expectedUrl =
          'https://openapi.tidal.com/v2/tracks/75413012?countryCode=US&include=artists%2Calbums';

      final expectedResult = TracksSingleResourceDataDocument.fromJson({
        'data': {
          'id': '75413012',
          'type': 'tracks',
          'attributes': {
            'title': 'Kill Jay Z',
            'version': 'Deluxe Edition',
            'isrc': 'QMJMT1701229',
            'duration': 'PT2M58S',
            'copyright': {
              'text':
                  '(p)(c) 2017 S. CARTER ENTERPRISES, LLC. MARKETED BY ROC NATION & DISTRIBUTED BY ROC NATION/UMG RECORDINGS INC.',
            },
            'explicit': true,
            'popularity': 0.85,
            'mediaTags': ['HIRES_LOSSLESS'],
            'key': 'CSharp',
            'keyScale': 'MAJOR',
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
      final result = await getSingleTrackImpl(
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
