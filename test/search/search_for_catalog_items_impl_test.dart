import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:tidal/src/search/search_for_catalog_items_impl.dart';
import 'package:tidal/src/types/search/search_results_single_document.dart';

void main() {
  group('Given a search query', () {
    test('Should return a search results document', () async {
      // Arrange
      String actualUrl = '';
      final client = MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": {
    "id": "search-results-jayz",
    "type": "searchResults",
    "attributes": {
      "trackingId": "abc123"
    },
    "relationships": {
      "albums": {
        "data": [{"id": "75413011", "type": "albums"}]
      },
      "artists": {
        "data": [{"id": "7804", "type": "artists"}]
      },
      "tracks": {
        "data": [{"id": "75623239", "type": "tracks"}]
      },
      "videos": {
        "data": [{"id": "75623240", "type": "videos"}]
      }
    }
  },
  "included": [
    {
      "id": "75413011",
      "type": "albums",
      "attributes": {
        "title": "4:44",
        "barcodeId": "00854242007552",
        "duration": "PT46M17S",
        "releaseDate": "2017-06-30",
        "numberOfVolumes": 1,
        "numberOfTracks": 13,
        "numberOfVideos": 0,
        "explicit": true,
        "copyright": {"text": "(p)(c) 2017 S. CARTER ENTERPRISES, LLC. MARKETED BY ROC NATION & DISTRIBUTED BY ROC NATION/UMG RECORDINGS INC."}
      }
    },
    {
      "id": "7804",
      "type": "artists",
      "attributes": {
        "name": "JAY Z"
      }
    },
    {
      "id": "75623239",
      "type": "tracks",
      "attributes": {
        "title": "Kill Jay Z",
        "version": "Kill Jay Z",
        "isrc": "TIDAL2274",
        "duration": "PT0M30S",
        "copyright": {"text": "(p)(c) 2017 S. CARTER ENTERPRISES, LLC. MARKETED BY ROC NATION & DISTRIBUTED BY ROC NATION/UMG RECORDINGS INC."},
        "explicit": true,
        "popularity": 0.85
      }
    },
    {
      "id": "75623240",
      "type": "videos",
      "attributes": {
        "title": "Kill Jay Z",
        "version": "Kill Jay Z",
        "isrc": "TIDAL2274",
        "duration": "PT0M30S",
        "explicit": true,
        "popularity": 0.90
      }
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
      const query = 'jayz';
      const countryCode = 'US';
      const expectedUrl =
          'https://openapi.tidal.com/v2/searchResults/jayz?countryCode=US&include=albums%2Cartists%2Ctracks%2Cvideos';

      final expectedResult = SearchResultsSingleResourceDataDocument.fromJson({
        'data': {
          'id': 'search-results-jayz',
          'type': 'searchResults',
          'attributes': {'trackingId': 'abc123'},
          'relationships': {
            'albums': {
              'data': [
                {'id': '75413011', 'type': 'albums'},
              ],
            },
            'artists': {
              'data': [
                {'id': '7804', 'type': 'artists'},
              ],
            },
            'tracks': {
              'data': [
                {'id': '75623239', 'type': 'tracks'},
              ],
            },
            'videos': {
              'data': [
                {'id': '75623240', 'type': 'videos'},
              ],
            },
          },
        },
        'included': [
          {
            'id': '75413011',
            'type': 'albums',
            'attributes': {
              'title': '4:44',
              'barcodeId': '00854242007552',
              'duration': 'PT46M17S',
              'releaseDate': '2017-06-30',
              'numberOfVolumes': 1,
              'numberOfTracks': 13,
              'numberOfVideos': 0,
              'explicit': true,
              'copyright': {
                'text':
                    '(p)(c) 2017 S. CARTER ENTERPRISES, LLC. MARKETED BY ROC NATION & DISTRIBUTED BY ROC NATION/UMG RECORDINGS INC.',
              },
            },
          },
          {
            'id': '7804',
            'type': 'artists',
            'attributes': {'name': 'JAY Z'},
          },
          {
            'id': '75623239',
            'type': 'tracks',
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
              'popularity': 0.85,
            },
          },
          {
            'id': '75623240',
            'type': 'videos',
            'attributes': {
              'title': 'Kill Jay Z',
              'version': 'Kill Jay Z',
              'isrc': 'TIDAL2274',
              'duration': 'PT0M30S',
              'explicit': true,
              'popularity': 0.90,
            },
          },
        ],
      });

      // Act
      final result = await searchForCatalogItemsImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        query: query,
        countryCode: countryCode,
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result.data, expectedResult.data);
      expect(result.included, expectedResult.included);
    });
  });
}
