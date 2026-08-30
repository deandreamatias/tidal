import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('TidalPagination for the OpenAPI Links schema', () {
    test('parses self, next and the nextCursor from links.meta', () {
      // Arrange
      const json = {
        'self': '/albums/123',
        'next': '/albums/123?page[cursor]=abc',
        'meta': {'nextCursor': 'abc'},
      };

      // Act
      final pagination = TidalPagination.fromJson(json);

      // Assert
      expect(pagination.selfUrl, '/albums/123');
      expect(pagination.nextUrl, '/albums/123?page[cursor]=abc');
      expect(pagination.nextCursor, 'abc');
      expect(pagination.hasNextPage, isTrue);
    });

    test('is the last page when links.meta.nextCursor is absent', () {
      // Arrange & Act
      final pagination = TidalPagination.fromJson(const {
        'self': '/albums/123',
      });

      // Assert
      expect(pagination.nextCursor, isNull);
      expect(pagination.nextUrl, isNull);
      expect(pagination.hasNextPage, isFalse);
    });
  });
}
