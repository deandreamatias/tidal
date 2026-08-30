import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:tidal/src/commons/handle_http_response.dart';
import 'package:tidal/src/types/artist/artists_resource_object.dart';
import 'package:tidal/src/types/tidal_error.dart';
import 'package:tidal/src/types/tidal_parse_exception.dart';

void main() {
  group('handleHttpResponse', () {
    group('When response is successful (status < 400)', () {
      test('Should call onSuccessfulResponse with decoded JSON', () {
        // Arrange
        final response = http.Response('{"data": "test"}', 200);

        // Act
        final result = handleHttpResponse(
          response: response,
          onSuccessfulResponse: (json) => json,
        );

        // Assert
        expect(result, {'data': 'test'});
      });
    });

    group('When response is 4xx/5xx with JSON:API error document', () {
      test('Should throw TidalApiErrorDocument preserving error fields', () {
        // Arrange
        final response = http.Response(
          jsonEncode({
            'errors': [
              {
                'status': '400',
                'code': 'INVALID_PARAMETER',
                'detail': 'country code is required',
                'source': {'parameter': 'countryCode'},
              },
            ],
          }),
          400,
        );

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(
            isA<TidalApiErrorDocument>()
                .having((e) => e.errors, 'errors', hasLength(1))
                .having((e) => e.errors.first.code, 'code', 'INVALID_PARAMETER')
                .having((e) => e.errors.first.status, 'status', '400')
                .having(
                  (e) => e.errors.first.source?.parameter,
                  'source.parameter',
                  'countryCode',
                ),
          ),
        );
      });

      for (final statusCode in [401, 404, 429, 500, 503]) {
        test('Should throw TidalApiErrorDocument for status $statusCode', () {
          // Arrange
          final response = http.Response(
            jsonEncode({
              'errors': [
                {
                  'status': '$statusCode',
                  'code': 'ERROR_$statusCode',
                  'detail': 'Error for $statusCode',
                },
              ],
            }),
            statusCode,
          );

          // Act & Assert
          expect(
            () => handleHttpResponse(
              response: response,
              onSuccessfulResponse: (json) => json,
            ),
            throwsA(
              isA<TidalApiErrorDocument>().having(
                (e) => e.errors.first,
                'first error',
                isA<TidalApiError>()
                    .having((e) => e.status, 'status', '$statusCode')
                    .having((e) => e.code, 'code', 'ERROR_$statusCode')
                    .having((e) => e.detail, 'detail', 'Error for $statusCode'),
              ),
            ),
          );
        });
      }
    });

    group('When response is 4xx/5xx without errors key', () {
      for (final statusCode in [400, 401, 500]) {
        test('Should throw TidalApiErrorDocument with empty errors for '
            '$statusCode', () {
          // Arrange
          final response = http.Response('{"message": "error"}', statusCode);

          // Act & Assert
          expect(
            () => handleHttpResponse(
              response: response,
              onSuccessfulResponse: (json) => json,
            ),
            throwsA(
              isA<TidalApiErrorDocument>().having(
                (e) => e.errors,
                'errors',
                isEmpty,
              ),
            ),
          );
        });
      }
    });

    group('When response body is malformed', () {
      test('Should throw FormatException for invalid JSON', () {
        // Arrange
        final response = http.Response('not json', 200);

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<FormatException>()),
        );
      });

      test('Should throw FormatException for empty body', () {
        // Arrange
        final response = http.Response('', 200);

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<FormatException>()),
        );
      });
    });

    group('When parsing throws a PickException', () {
      test('Should rethrow as TidalParseException for successful response', () {
        // Arrange
        final response = http.Response('{"attributes": {"name": "test"}}', 200);

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: ArtistsResourceObject.fromJson,
          ),
          throwsA(
            isA<TidalParseException>().having(
              (e) => e.message,
              'message',
              contains('id'),
            ),
          ),
        );
      });

      test('Should rethrow as TidalParseException for malformed error '
          'document', () {
        // Arrange
        final response = http.Response(
          jsonEncode({
            'errors': [
              {'status': '400'},
            ],
          }),
          400,
        );

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<TidalParseException>()),
        );
      });
    });
  });
}
