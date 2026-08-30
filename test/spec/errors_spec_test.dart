import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:tidal/src/commons/handle_http_response.dart';
import 'package:tidal/src/types/tidal_error.dart';

void main() {
  group('Error_Object', () {
    test('parses every spec field including source', () {
      final error = TidalApiError.fromJson({
        'id': 'error-1',
        'status': '400',
        'code': 'INVALID_PARAMETER',
        'detail': 'country code is required',
        'source': {
          'parameter': 'countryCode',
          'pointer': '/data/id',
          'header': 'X-Header',
        },
      });

      expect(error.id, 'error-1');
      expect(error.status, '400');
      expect(error.code, 'INVALID_PARAMETER');
      expect(error.detail, 'country code is required');
      expect(error.source?.parameter, 'countryCode');
      expect(error.source?.pointer, '/data/id');
      expect(error.source?.header, 'X-Header');
    });

    test('parses missing optional fields as null', () {
      final error = TidalApiError.fromJson({
        'code': 'UNKNOWN',
        'detail': 'An unknown error occurred',
      });

      expect(error.id, isNull);
      expect(error.status, isNull);
      expect(error.source, isNull);
      expect(error.code, 'UNKNOWN');
      expect(error.detail, 'An unknown error occurred');
    });
  });

  group('Errors_Document', () {
    test('parses errors and links', () {
      final document = TidalApiErrorDocument.fromJson({
        'errors': [
          {
            'status': '404',
            'code': 'NOT_FOUND',
            'detail': 'Resource not found',
          },
        ],
        'links': {
          'self': '/albums/123',
          'next': '/albums/123?page[cursor]=abc',
          'meta': {'nextCursor': 'abc'},
        },
      });

      expect(document.errors, hasLength(1));
      expect(document.errors.first.status, '404');
      expect(document.errors.first.code, 'NOT_FOUND');
    });
  });

  group('handleHttpResponse error handling', () {
    group('400 with source.parameter', () {
      test('Should throw TidalApiErrorDocument preserving source', () {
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
            isA<TidalApiErrorDocument>().having(
              (e) => e.errors.first,
              'first error',
              isA<TidalApiError>()
                  .having((e) => e.status, 'status', '400')
                  .having((e) => e.code, 'code', 'INVALID_PARAMETER')
                  .having((e) => e.detail, 'detail', 'Invalid country code')
                  .having(
                    (e) => e.source?.parameter,
                    'source.parameter',
                    'countryCode',
                  ),
            ),
          ),
        );
      });
    });

    group('4xx/5xx with JSON:API error document', () {
      for (final statusCode in [401, 404, 429, 500, 503]) {
        test('Should throw TidalApiErrorDocument with spec fields for '
            '$statusCode', () {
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

    group('without errors key or empty errors list', () {
      test('Should throw TidalApiErrorDocument with empty errors for 400', () {
        final response = http.Response('{"message": "bad request"}', 400);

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

      test('Should throw TidalApiErrorDocument with empty errors list', () {
        final response = http.Response(jsonEncode({'errors': []}), 400);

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

      test('Should throw TidalApiErrorDocument with empty errors for 500', () {
        final response = http.Response('{"message": "server error"}', 500);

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
    });

    group('successful response', () {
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
