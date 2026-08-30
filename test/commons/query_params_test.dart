import 'package:test/test.dart';
import 'package:tidal/src/commons/query_params.dart';

void main() {
  group('QueryParams', () {
    group('add', () {
      test('Should add a single parameter', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.add('countryCode', 'US');
        final result = params.build();

        // Assert
        expect(result, {'countryCode': 'US'});
      });

      test('Should overwrite existing parameter with same key', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.add('countryCode', 'US');
        params.add('countryCode', 'GB');
        final result = params.build();

        // Assert
        expect(result, {'countryCode': 'GB'});
      });
    });

    group('addFilter', () {
      test('Should add a single filter value', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.addFilter('id', '123');
        final result = params.toQueryString();

        // Assert
        expect(result, contains('filter%5Bid%5D=123'));
      });

      test('Should add multiple values for the same filter field', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.addFilter('id', '123');
        params.addFilter('id', '456');
        final result = params.toQueryString();

        // Assert
        expect(result, contains('filter%5Bid%5D=123'));
        expect(result, contains('filter%5Bid%5D=456'));
      });

      test('Should encode filter key correctly', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.addFilter('barcodeId', '00854242007552');
        final result = params.toQueryString();

        // Assert
        expect(result, contains('filter%5BbarcodeId%5D=00854242007552'));
      });
    });

    group('addInclude', () {
      test('Should join includes with commas', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.addInclude(['artists', 'albums']);
        final result = params.build();

        // Assert
        expect(result, {'include': 'artists,albums'});
      });

      test('Should produce empty value for empty list', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.addInclude([]);
        final result = params.build();

        // Assert
        expect(result, {'include': ''});
      });
    });

    group('addCursor', () {
      test('Should add cursor when non-null', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.addCursor('abc123');
        final result = params.build();

        // Assert
        expect(result, {'page[cursor]': 'abc123'});
      });

      test('Should not add cursor when null', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.addCursor(null);
        final result = params.build();

        // Assert
        expect(result, isEmpty);
      });
    });

    group('toQueryString', () {
      test('Should encode special characters in values', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.add('query', 'hello world');
        final result = params.toQueryString();

        // Assert
        expect(result, contains('query=hello%20world'));
      });

      test('Should handle mixed params and list params', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.add('countryCode', 'US');
        params.addFilter('id', '123');
        params.addInclude(['artists']);
        final result = params.toQueryString();

        // Assert
        expect(result, contains('countryCode=US'));
        expect(result, contains('filter%5Bid%5D=123'));
        expect(result, contains('include=artists'));
      });
    });

    group('build', () {
      test('Should combine all param types into a map', () {
        // Arrange
        final params = QueryParams();

        // Act
        params.add('countryCode', 'US');
        params.addInclude(['artists', 'albums']);
        params.addCursor('cursor123');
        final result = params.build();

        // Assert
        expect(result, {
          'countryCode': 'US',
          'include': 'artists,albums',
          'page[cursor]': 'cursor123',
        });
      });
    });
  });
}
