import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:tidal/src/commons/handle_http_response.dart';
import 'package:tidal/src/types/tidal_error.dart';

void main() {
  group('handleHttpResponse error API implementations', () {
    group('400 with source.parameter', () {
      test('Should throw TidalError containing BadRequestTidalErrorItem', () {
        final response = http.Response(
          jsonEncode({
            'errors': [
              {
                'status': '400',
                'code': 'INVALID_PARAMETER',
                'detail': 'Invalid country code',
                'source': {'parameter': 'countryCode'},
              },
            ],
          }),
          400,
        );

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
                  .having((e) => e.detail, 'detail', 'Invalid country code'),
            ),
          ),
        );
      });
    });

    group('401 Unauthorized', () {
      test('Should throw TidalError with TidalErrorItem', () {
        final response = http.Response(
          jsonEncode({
            'errors': [
              {
                'status': '401',
                'code': 'UNAUTHORIZED',
                'detail': 'Access token is invalid',
              },
            ],
          }),
          401,
        );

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
                  .having((e) => e.category, 'category', '401')
                  .having((e) => e.code, 'code', 'UNAUTHORIZED')
                  .having((e) => e.detail, 'detail', 'Access token is invalid'),
            ),
          ),
        );
      });
    });

    group('404 Not Found', () {
      test('Should throw TidalError with TidalErrorItem', () {
        final response = http.Response(
          jsonEncode({
            'errors': [
              {
                'status': '404',
                'code': 'NOT_FOUND',
                'detail': 'Resource not found',
              },
            ],
          }),
          404,
        );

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
                  .having((e) => e.category, 'category', '404')
                  .having((e) => e.code, 'code', 'NOT_FOUND'),
            ),
          ),
        );
      });
    });

    group('429 Too Many Requests', () {
      test('Should throw TidalError with TidalErrorItem', () {
        final response = http.Response(
          jsonEncode({
            'errors': [
              {
                'status': '429',
                'code': 'RATE_LIMIT_EXCEEDED',
                'detail': 'Too many requests',
              },
            ],
          }),
          429,
        );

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
                  .having((e) => e.category, 'category', '429')
                  .having((e) => e.code, 'code', 'RATE_LIMIT_EXCEEDED'),
            ),
          ),
        );
      });
    });

    group('500 Server Error', () {
      test('Should throw TidalError with TidalErrorItem', () {
        final response = http.Response(
          jsonEncode({
            'errors': [
              {
                'status': '500',
                'code': 'INTERNAL_ERROR',
                'detail': 'Internal server error',
              },
            ],
          }),
          500,
        );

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
                  .having((e) => e.category, 'category', '500')
                  .having((e) => e.code, 'code', 'INTERNAL_ERROR'),
            ),
          ),
        );
      });
    });

    group('400 without errors key', () {
      test('Should throw TidalError with empty errors list', () {
        final response = http.Response('{"message": "bad request"}', 400);

        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<TidalError>().having((e) => e.errors, 'errors', isEmpty)),
        );
      });
    });

    group('400 with empty errors list', () {
      test('Should throw TidalError with empty errors list', () {
        final response = http.Response(jsonEncode({'errors': []}), 400);

        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<TidalError>().having((e) => e.errors, 'errors', isEmpty)),
        );
      });
    });

    group('500 without errors key', () {
      test('Should throw TidalError with empty errors list', () {
        final response = http.Response('{"message": "server error"}', 500);

        expect(
          () => handleHttpResponse(
            response: response,
            onSuccessfulResponse: (json) => json,
          ),
          throwsA(isA<TidalError>().having((e) => e.errors, 'errors', isEmpty)),
        );
      });
    });

    group('200 successful response', () {
      test('Should call onSuccessfulResponse with decoded JSON', () {
        final response = http.Response(jsonEncode({'data': 'test-value'}), 200);

        final result = handleHttpResponse(
          response: response,
          onSuccessfulResponse: (json) => json['data'],
        );

        expect(result, 'test-value');
      });
    });
  });
}
