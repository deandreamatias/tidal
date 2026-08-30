import 'package:test/test.dart';
import 'package:tidal/src/types/tidal_error.dart';

void main() {
  group('TidalApiErrorSource', () {
    test('Should construct from JSON with all fields', () {
      // Arrange
      final json = {
        'parameter': 'countryCode',
        'pointer': '/data/attributes/title',
        'header': 'X-Custom',
      };

      // Act
      final result = TidalApiErrorSource.fromJson(json);

      // Assert
      expect(result.parameter, 'countryCode');
      expect(result.pointer, '/data/attributes/title');
      expect(result.header, 'X-Custom');
    });

    test('Should handle empty JSON map', () {
      // Arrange
      final json = <String, dynamic>{};

      // Act
      final result = TidalApiErrorSource.fromJson(json);

      // Assert
      expect(result.parameter, isNull);
      expect(result.pointer, isNull);
      expect(result.header, isNull);
    });

    test('Should have correct Equatable props', () {
      // Arrange
      const source = TidalApiErrorSource(
        parameter: 'param',
        pointer: '/pointer',
        header: 'header',
      );

      // Assert
      expect(source.props, ['param', '/pointer', 'header']);
    });
  });

  group('TidalApiError', () {
    test('Should construct from JSON with all fields', () {
      // Arrange
      final json = {
        'id': 'error-1',
        'status': '400',
        'code': 'INVALID',
        'detail': 'Invalid request',
        'source': {'parameter': 'countryCode'},
      };

      // Act
      final result = TidalApiError.fromJson(json);

      // Assert
      expect(result.id, 'error-1');
      expect(result.status, '400');
      expect(result.code, 'INVALID');
      expect(result.detail, 'Invalid request');
      expect(result.source, isNotNull);
      expect(result.source!.parameter, 'countryCode');
    });

    test('Should handle null optional fields', () {
      // Arrange
      final json = {'code': 'CODE', 'detail': 'detail'};

      // Act
      final result = TidalApiError.fromJson(json);

      // Assert
      expect(result.id, isNull);
      expect(result.status, isNull);
      expect(result.source, isNull);
      expect(result.code, 'CODE');
      expect(result.detail, 'detail');
    });

    test('Should have correct Equatable props', () {
      // Arrange
      const error = TidalApiError(
        id: 'id',
        status: '400',
        code: 'CODE',
        detail: 'detail',
      );

      // Assert
      expect(error.props, ['id', '400', 'CODE', 'detail', null]);
    });
  });

  group('TidalApiErrorDocument', () {
    test('Should construct from JSON with errors', () {
      // Arrange
      final json = {
        'errors': [
          {'status': '400', 'code': 'INVALID', 'detail': 'Invalid request'},
        ],
      };

      // Act
      final result = TidalApiErrorDocument.fromJson(json);

      // Assert
      expect(result.errors, hasLength(1));
      expect(result.errors.first.code, 'INVALID');
    });

    test('Should default to empty list when errors key is missing', () {
      // Arrange
      final json = <String, dynamic>{};

      // Act
      final result = TidalApiErrorDocument.fromJson(json);

      // Assert
      expect(result.errors, isEmpty);
    });

    test('Should default to empty list when errors is null', () {
      // Arrange
      final json = {'errors': null};

      // Act
      final result = TidalApiErrorDocument.fromJson(json);

      // Assert
      expect(result.errors, isEmpty);
    });

    test('Should have correct Equatable props', () {
      // Arrange
      const doc = TidalApiErrorDocument(errors: []);

      // Assert
      expect(doc.props, [[]]);
    });
  });
}
