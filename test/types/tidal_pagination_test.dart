import 'package:test/test.dart';
import 'package:tidal/src/types/tidal_pagination.dart';

void main() {
  group('TidalPagination', () {
    group('fromJson', () {
      test('Should parse links with self, next and meta.nextCursor', () {
        // Arrange
        final json = {
          'self': '/albums/123',
          'next': '/albums/123?page[cursor]=abc',
          'meta': {'nextCursor': 'abc'},
        };

        // Act
        final result = TidalPagination.fromJson(json);

        // Assert
        expect(result.selfUrl, '/albums/123');
        expect(result.nextUrl, '/albums/123?page[cursor]=abc');
        expect(result.nextCursor, 'abc');
        expect(result.hasNextPage, isTrue);
      });

      test('Should handle missing keys', () {
        // Arrange
        final json = <String, dynamic>{};

        // Act
        final result = TidalPagination.fromJson(json);

        // Assert
        expect(result.nextCursor, isNull);
        expect(result.nextUrl, isNull);
        expect(result.selfUrl, isNull);
      });

      test('Should handle null meta', () {
        // Arrange
        final json = {
          'self': '/albums/123',
          'next': '/albums/123?page[cursor]=abc',
          'meta': null,
        };

        // Act
        final result = TidalPagination.fromJson(json);

        // Assert
        expect(result.nextCursor, isNull);
        expect(result.nextUrl, '/albums/123?page[cursor]=abc');
        expect(result.selfUrl, '/albums/123');
      });
    });

    group('hasNextPage', () {
      test('Should return true when nextCursor is present', () {
        // Arrange
        const pagination = TidalPagination(nextCursor: 'abc');

        // Assert
        expect(pagination.hasNextPage, isTrue);
      });

      test('Should return false when nextCursor is null', () {
        // Arrange
        const pagination = TidalPagination();

        // Assert
        expect(pagination.hasNextPage, isFalse);
      });
    });
  });
}
