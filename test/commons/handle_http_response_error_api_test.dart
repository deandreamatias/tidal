import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:tidal/src/commons/handle_http_response.dart';
import 'package:tidal/src/types/tidal_error.dart';

void main() {
  group('handleHttpResponse error API implementations', () {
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

    for (final statusCode in [401, 404, 429, 500]) {
      test('Should throw TidalApiErrorDocument for $statusCode', () {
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
                  .having((e) => e.code, 'code', 'ERROR_$statusCode'),
            ),
          ),
        );
      });
    }

    for (final statusCode in [400, 500]) {
      test('Should throw TidalApiErrorDocument with empty errors for '
          '$statusCode without errors key', () {
        final response = http.Response('{"message": "error"}', statusCode);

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

    test(
      'Should throw TidalApiErrorDocument with empty errors for empty list',
      () {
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
      },
    );

    test('Should call onSuccessfulResponse for 200', () {
      final response = http.Response(jsonEncode({'data': 'test-value'}), 200);

      final result = handleHttpResponse(
        response: response,
        onSuccessfulResponse: (json) => json['data'],
      );

      expect(result, 'test-value');
    });
  });
}
