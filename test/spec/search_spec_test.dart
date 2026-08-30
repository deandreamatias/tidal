import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/testing.dart' as http_testing;
import 'package:test/test.dart';
import 'package:tidal/src/search/search_for_catalog_items_impl.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('Given a search query', () {
    test(
      'Should request filter[query] on /searchResults and parse a list document',
      () async {
        // Arrange
        String actualUrl = '';
        final client = http_testing.MockClient((request) async {
          actualUrl = request.url.toString();
          return Response(
            jsonEncode({
              'data': [
                {
                  'id': 'abc',
                  'type': 'searchResults',
                  'attributes': {'query': 'jayz', 'trackingId': 'tracking-1'},
                },
              ],
              'links': {'self': '/searchResults'},
            }),
            200,
          );
        });
        final tidalAuthToken = TidalAuthToken(
          accessToken: 'accessToken',
          tokenType: 'tokenType',
          expiresIn: 86400,
          createdAt: DateTime(2023),
        );
        const expectedUrl =
            'https://openapi.tidal.com/v2/searchResults?filter%5Bquery%5D=jayz'
            '&countryCode=US&include=albums%2Cartists%2Ctracks%2Cvideos';

        // Act
        final result = await searchForCatalogItemsImpl(
          client,
          tidalAuthToken: tidalAuthToken,
          query: 'jayz',
          countryCode: 'US',
        );

        // Assert
        expect(actualUrl, expectedUrl);
        expect(result, isA<SearchResultsMultiResourceDataDocument>());
        expect(result.data, hasLength(1));
        expect(result.data.first.attributes?.query, 'jayz');
      },
    );
  });
}
