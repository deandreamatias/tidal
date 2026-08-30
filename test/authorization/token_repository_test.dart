import 'package:http/http.dart' as http;
import 'package:http/testing.dart' as http_testing;
import 'package:test/test.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:tidal/src/authorization/token_repository.dart';

void main() {
  group('TokenRepository', () {
    group('getCredentials', () {
      test('Should return cached token when not expired', () async {
        final cachedToken = TidalAuthToken(
          accessToken: 'cached-token',
          tokenType: 'bearer',
          expiresIn: 86400,
          createdAt: DateTime.now().subtract(const Duration(minutes: 1)),
        );
        var callCount = 0;
        final client = http_testing.MockClient((request) async {
          callCount++;
          return http.Response('', 200);
        });

        final repo = TokenRepository(
          client: client,
          clientId: 'id',
          clientSecret: 'secret',
          currentToken: cachedToken,
        );

        final result = await repo.getCredentials();

        expect(result.accessToken, 'cached-token');
        expect(callCount, 0);
      });

      test(
        'Should acquire new client credentials when no cached token',
        () async {
          final client = http_testing.MockClient((request) async {
            expect(
              request.url.toString(),
              'https://auth.tidal.com/v1/oauth2/token',
            );
            expect(request.method, 'POST');
            expect(request.body, 'grant_type=client_credentials');
            return http.Response(
              '{"access_token":"new-token","token_type":"bearer","expires_in":3600}',
              200,
            );
          });

          final repo = TokenRepository(
            client: client,
            clientId: 'my-id',
            clientSecret: 'my-secret',
          );

          final result = await repo.getCredentials();

          expect(result.accessToken, 'new-token');
          expect(result.tokenType, 'bearer');
          expect(result.expiresIn, 3600);
          expect(result.clientId, 'my-id');
        },
      );

      test(
        'Should refresh token when apiErrorSubStatus is provided and refresh token exists',
        () async {
          final expiredToken = TidalAuthToken(
            accessToken: 'old-token',
            tokenType: 'bearer',
            expiresIn: 3600,
            createdAt: DateTime.now().subtract(const Duration(hours: 2)),
            refreshToken: 'refresh-token-123',
          );
          var callCount = 0;
          final client = http_testing.MockClient((request) async {
            callCount++;
            expect(request.body, contains('grant_type=refresh_token'));
            expect(request.body, contains('refresh_token=refresh-token-123'));
            return http.Response(
              '{"access_token":"refreshed-token","token_type":"bearer","expires_in":3600}',
              200,
            );
          });

          final repo = TokenRepository(
            client: client,
            clientId: 'id',
            clientSecret: 'secret',
            currentToken: expiredToken,
          );

          final result = await repo.getCredentials(apiErrorSubStatus: '11003');

          expect(result.accessToken, 'refreshed-token');
          expect(callCount, 1);
        },
      );

      test(
        'Should fall back to client credentials when apiErrorSubStatus provided but no refresh token',
        () async {
          final expiredToken = TidalAuthToken(
            accessToken: 'old-token',
            tokenType: 'bearer',
            expiresIn: 3600,
            createdAt: DateTime.now().subtract(const Duration(hours: 2)),
          );
          final client = http_testing.MockClient((request) async {
            expect(request.body, 'grant_type=client_credentials');
            return http.Response(
              '{"access_token":"cc-token","token_type":"bearer","expires_in":3600}',
              200,
            );
          });

          final repo = TokenRepository(
            client: client,
            clientId: 'id',
            clientSecret: 'secret',
            currentToken: expiredToken,
          );

          final result = await repo.getCredentials(apiErrorSubStatus: '11003');

          expect(result.accessToken, 'cc-token');
        },
      );

      test('Should refresh expired token with refresh token', () async {
        final expiredToken = TidalAuthToken(
          accessToken: 'old-token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
          refreshToken: 'my-refresh-token',
        );
        final client = http_testing.MockClient((request) async {
          expect(request.body, contains('grant_type=refresh_token'));
          expect(request.body, contains('refresh_token=my-refresh-token'));
          return http.Response(
            '{"access_token":"refreshed","token_type":"bearer","expires_in":3600}',
            200,
          );
        });

        final repo = TokenRepository(
          client: client,
          clientId: 'id',
          clientSecret: 'secret',
          currentToken: expiredToken,
        );

        final result = await repo.getCredentials();

        expect(result.accessToken, 'refreshed');
      });

      test(
        'Should fall through to client credentials when refresh fails',
        () async {
          final expiredToken = TidalAuthToken(
            accessToken: 'old-token',
            tokenType: 'bearer',
            expiresIn: 3600,
            createdAt: DateTime.now().subtract(const Duration(hours: 2)),
            refreshToken: 'bad-refresh-token',
          );
          var refreshCalled = false;
          var ccCalled = false;
          final client = http_testing.MockClient((request) async {
            final body = request.body;
            if (body.contains('grant_type=refresh_token')) {
              refreshCalled = true;
              return http.Response('error=invalid_grant', 400);
            }
            if (body.contains('grant_type=client_credentials')) {
              ccCalled = true;
              return http.Response(
                '{"access_token":"cc-token","token_type":"bearer","expires_in":3600}',
                200,
              );
            }
            return http.Response('error', 500);
          });

          final repo = TokenRepository(
            client: client,
            clientId: 'id',
            clientSecret: 'secret',
            currentToken: expiredToken,
          );

          final result = await repo.getCredentials();

          expect(refreshCalled, isTrue);
          expect(ccCalled, isTrue);
          expect(result.accessToken, 'cc-token');
        },
      );
    });

    group('Token upgrade', () {
      test(
        'Should upgrade token when previousClientSecret is different',
        () async {
          final client = http_testing.MockClient((request) async {
            expect(request.body, contains('grant_type=update_client'));
            expect(request.body, contains('client_secret=new-secret'));
            return http.Response(
              '{"access_token":"upgraded-token","token_type":"bearer","expires_in":3600}',
              200,
            );
          });

          final repo = TokenRepository(
            client: client,
            clientId: 'id',
            clientSecret: 'new-secret',
            previousClientSecret: 'old-secret',
          );

          final result = await repo.getCredentials();

          expect(result.accessToken, 'upgraded-token');
        },
      );

      test('Should fall back to client credentials when upgrade fails', () async {
        final client = http_testing.MockClient((request) async {
          final body = request.body;
          if (body.contains('grant_type=update_client')) {
            return http.Response('error=invalid_grant', 400);
          }
          if (body.contains('grant_type=client_credentials')) {
            return http.Response(
              '{"access_token":"fallback-token","token_type":"bearer","expires_in":3600}',
              200,
            );
          }
          return http.Response('error', 500);
        });

        final repo = TokenRepository(
          client: client,
          clientId: 'id',
          clientSecret: 'new-secret',
          previousClientSecret: 'old-secret',
        );

        final result = await repo.getCredentials();

        expect(result.accessToken, 'fallback-token');
      });
    });

    group('Client credentials failure', () {
      test('Should throw exception on non-200 response', () async {
        final client = http_testing.MockClient((request) async {
          return http.Response('error=server_error', 500);
        });

        final repo = TokenRepository(
          client: client,
          clientId: 'id',
          clientSecret: 'secret',
        );

        expect(() => repo.getCredentials(), throwsA(isA<Exception>()));
      });
    });

    group('Token caching', () {
      test('Should cache token after client credentials acquisition', () async {
        var callCount = 0;
        final client = http_testing.MockClient((request) async {
          callCount++;
          return http.Response(
            '{"access_token":"token-$callCount","token_type":"bearer","expires_in":86400}',
            200,
          );
        });

        final repo = TokenRepository(
          client: client,
          clientId: 'id',
          clientSecret: 'secret',
        );

        final result1 = await repo.getCredentials();
        final result2 = await repo.getCredentials();

        expect(result1.accessToken, 'token-1');
        expect(result2.accessToken, 'token-1');
        expect(callCount, 1);
      });
      test(
        'Should fall back to form-encoded parsing when response is not JSON',
        () async {
          final client = http_testing.MockClient((request) async {
            return http.Response(
              'access_token=form-token&token_type=bearer&expires_in=3600',
              200,
            );
          });

          final repo = TokenRepository(
            client: client,
            clientId: 'id',
            clientSecret: 'secret',
          );

          final result = await repo.getCredentials();

          expect(result.accessToken, 'form-token');
          expect(result.tokenType, 'bearer');
          expect(result.expiresIn, 3600);
        },
      );
    });
  });
}
