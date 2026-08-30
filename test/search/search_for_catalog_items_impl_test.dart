import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:tidal/src/search/search_for_catalog_items_impl.dart';

void main() {
  group('Given a search query', () {
    test('Should return a search results document', () async {
      // Arrange
      String actualUrl = '';
      final client = MockClient((request) async {
        actualUrl = request.url.toString();
        return Response('''{
  "data": [
    {
      "id": "search-results-jayz",
      "type": "searchResults",
      "attributes": {
        "query": "jayz",
        "trackingId": "abc123"
      },
      "relationships": {
        "albums": {"data": [{"id": "75413011", "type": "albums"}]},
        "artists": {"data": [{"id": "7804", "type": "artists"}]},
        "tracks": {"data": [{"id": "75623239", "type": "tracks"}]},
        "videos": {"data": [{"id": "75623240", "type": "videos"}]}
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
          'https://openapi.tidal.com/v2/searchResults?filter%5Bquery%5D=jayz'
          '&countryCode=US&include=albums%2Cartists%2Ctracks%2Cvideos';

      // Act
      final result = await searchForCatalogItemsImpl(
        client,
        tidalAuthToken: tidalAuthToken,
        query: query,
        countryCode: countryCode,
      );

      // Assert
      expect(actualUrl, expectedUrl);
      expect(result.data, hasLength(1));
      expect(result.data.first.attributes?.query, 'jayz');
      expect(
        result.data.first.relationships?.tracks?.data.first.id,
        '75623239',
      );
    });
  });
}
