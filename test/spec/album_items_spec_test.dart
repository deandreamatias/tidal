import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/testing.dart' as http_testing;
import 'package:test/test.dart';
import 'package:tidal/src/album/get_album_items_impl.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('Given an album id and a country code', () {
    test(
      'Should request the items relationship and parse item identifiers',
      () async {
        // Arrange
        String actualUrl = '';
        final client = http_testing.MockClient((request) async {
          actualUrl = request.url.toString();
          return Response(
            jsonEncode({
              'data': [
                {
                  'id': '75413012',
                  'type': 'tracks',
                  'meta': {
                    'trackNumber': 1,
                    'volumeNumber': 1,
                    'itemCursor': 'abc',
                  },
                },
              ],
              'links': {
                'self': '/albums/75413011/relationships/items',
                'next': '/albums/75413011/relationships/items?page[cursor]=abc',
                'meta': {'nextCursor': 'abc'},
              },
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
            'https://openapi.tidal.com/v2/albums/75413011/relationships/items'
            '?countryCode=US';

        // Act
        final result = await getAlbumItemsImpl(
          client,
          tidalAuthToken: tidalAuthToken,
          albumId: '75413011',
          countryCode: 'US',
        );

        // Assert
        expect(actualUrl, expectedUrl);
        expect(result, isA<AlbumsItemsMultiRelationshipDataDocument>());
        expect(result.data, hasLength(1));
        expect(result.data.first.id, '75413012');
        expect(result.data.first.type, 'tracks');
        expect(result.data.first.meta?.trackNumber, 1);
        expect(result.data.first.meta?.volumeNumber, 1);
        expect(result.links?.nextCursor, 'abc');
      },
    );
  });
}
