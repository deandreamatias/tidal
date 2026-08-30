import 'package:http/http.dart';
import 'package:http/testing.dart' as http_testing;
import 'package:test/test.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:tidal/src/track/get_similar_tracks_for_given_track.dart';
import 'package:tidal/src/types/track/tracks_multi_relationship_document.dart';

void main() {
  group('Given a track id and a country code', () {
    test('Should return a tracks multi relationship document', () async {
      // Arrange
      String actualUrl = '';
      final client = http_testing.MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": [
    {
      "id": "251380836",
      "type": "tracks"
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
          'https://openapi.tidal.com/v2/tracks/234815507/relationships/similarTracks?countryCode=US';
      final expectedResult = TracksMultiRelationshipDataDocument.fromJson({
        'data': [
          {'id': '251380836', 'type': 'tracks'},
        ],
      });

      // Act
      final result = await getSimilarTracksForGivenTrackImpl(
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
