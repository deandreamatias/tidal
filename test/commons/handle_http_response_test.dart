import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:tidal/src/commons/handle_http_response.dart';
import 'package:tidal/src/types/tidal_error.dart';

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

    group('When response is 400 with JSON:API error document', () {
      test(
        'Should throw TidalError with BadRequestTidalErrorItem when source.parameter exists',
        () {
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
              isA<TidalError>().having(
                (e) => e.errors.first,
                'first error',
                isA<BadRequestTidalErrorItem>()
                    .having((e) => e.field, 'field', 'countryCode')
                    .having((e) => e.code, 'code', 'INVALID_PARAMETER')
                    .having(
                      (e) => e.detail,
                      'detail',
                      'country code is required',
                    ),
              ),
            ),
          );
        },
      );

      test(
        'Should throw TidalError with empty field when source is absent',
        () {
          // Arrange
          final response = http.Response(
            jsonEncode({
              'errors': [
                {
                  'status': '400',
                  'code': 'INVALID_FORMAT',
                  'detail': 'Invalid ID format',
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
              isA<TidalError>().having(
                (e) => (e.errors.first as BadRequestTidalErrorItem).field,
                'field',
                '',
              ),
            ),
          );
        },
      );
    });

    group('When response is 400 without errors key', () {
      test('Should throw TidalError with empty errors list', () {
        // Arrange
        final response = http.Response('{"message": "bad request"}', 400);

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<TidalError>().having((e) => e.errors, 'errors', isEmpty)),
        );
      });
    });

    group('When response is 4xx/5xx with JSON:API error document', () {
      for (final statusCode in [401, 404, 429, 500, 503]) {
        test(
          'Should throw TidalError<TidalErrorItem> for status $statusCode',
          () {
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
                isA<TidalError>().having(
                  (e) => e.errors.first,
                  'first error',
                  isA<TidalErrorItem>()
                      .having((e) => e.category, 'category', '$statusCode')
                      .having((e) => e.code, 'code', 'ERROR_$statusCode')
                      .having(
                        (e) => e.detail,
                        'detail',
                        'Error for $statusCode',
                      ),
                ),
              ),
            );
          },
        );
      }
    });

    group('When response is 4xx/5xx without errors key', () {
      test('Should throw TidalError with empty errors list for 401', () {
        // Arrange
        final response = http.Response('{"message": "unauthorized"}', 401);

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<TidalError>().having((e) => e.errors, 'errors', isEmpty)),
        );
      });

      test('Should throw TidalError with empty errors list for 500', () {
        // Arrange
        final response = http.Response('{"message": "server error"}', 500);

        // Act & Assert
        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<TidalError>().having((e) => e.errors, 'errors', isEmpty)),
        );
      });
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

    group('When response is 400 with JSON:API errors and multiple errors', () {
      test('Should use first error for BadRequestTidalErrorItem', () {
        // Arrange
        final response = http.Response(
          jsonEncode({
            'errors': [
              {
                'status': '400',
                'code': 'FIRST_ERROR',
                'detail': 'First error detail',
                'source': {'parameter': 'firstParam'},
              },
              {
                'status': '400',
                'code': 'SECOND_ERROR',
                'detail': 'Second error detail',
                'source': {'parameter': 'secondParam'},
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
            isA<TidalError>().having(
              (e) => (e.errors.first as BadRequestTidalErrorItem).field,
              'first error field',
              'firstParam',
            ),
          ),
        );
      });
    });
  });
}
