import 'package:test/test.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';

void main() {
  group('TidalAuthToken', () {
    group('isExpired', () {
      test('Should return true when token is expired', () {
        final tidalAuthToken = TidalAuthToken(
          accessToken: 'accessToken',
          tokenType: 'tokenType',
          expiresIn: 86400,
          createdAt: DateTime(2022),
        );
        final result = tidalAuthToken.isExpired;
        expect(result, true);
      });

      test('Should return false when token is not expired', () {
        final tidalAuthToken = TidalAuthToken(
          accessToken: 'accessToken',
          tokenType: 'tokenType',
          expiresIn: 86400,
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        );
        final result = tidalAuthToken.isExpired;
        expect(result, false);
      });
    });

    group('fromJson', () {
      test('Should parse user token with user_id', () {
        final json = {
          'access_token': 'token123',
          'token_type': 'bearer',
          'expires_in': 3600,
          'refresh_token': 'refresh123',
          'user_id': '12345',
        };

        final result = TidalAuthToken.fromJson(
          json: json,
          createdAt: DateTime(2025),
        );

        expect(result.accessToken, 'token123');
        expect(result.tokenType, 'bearer');
        expect(result.expiresIn, 3600);
        expect(result.refreshToken, 'refresh123');
        expect(result.level, TidalTokenLevel.user);
      });

      test('Should parse client token without user_id', () {
        final json = {
          'access_token': 'token123',
          'token_type': 'bearer',
          'expires_in': 3600,
        };

        final result = TidalAuthToken.fromJson(
          json: json,
          createdAt: DateTime(2025),
        );

        expect(result.level, TidalTokenLevel.client);
        expect(result.refreshToken, isNull);
      });

      test('Should default missing fields to sensible values', () {
        final json = <String, dynamic>{};

        final result = TidalAuthToken.fromJson(
          json: json,
          createdAt: DateTime(2025),
        );

        expect(result.accessToken, '');
        expect(result.tokenType, 'bearer');
        expect(result.expiresIn, 0);
      });

      test('Should record clientId when provided', () {
        final json = {'access_token': 'token123'};

        final result = TidalAuthToken.fromJson(
          json: json,
          createdAt: DateTime(2025),
          clientId: 'my-client-id',
        );

        expect(result.clientId, 'my-client-id');
      });
    });

    group('expiresAt', () {
      test('Should return createdAt + expiresIn', () {
        final createdAt = DateTime(2025, 1, 1, 12, 0, 0);
        final token = TidalAuthToken(
          accessToken: 'token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: createdAt,
        );

        final result = token.expiresAt;

        expect(result, DateTime(2025, 1, 1, 13, 0, 0));
      });
    });

    group('hasRefreshToken', () {
      test('Should return true when refresh token is present', () {
        final token = TidalAuthToken(
          accessToken: 'token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
          refreshToken: 'refresh123',
        );
        expect(token.hasRefreshToken, isTrue);
      });

      test('Should return false when refresh token is null', () {
        final token = TidalAuthToken(
          accessToken: 'token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
        );
        expect(token.hasRefreshToken, isFalse);
      });

      test('Should return false when refresh token is empty', () {
        final token = TidalAuthToken(
          accessToken: 'token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
          refreshToken: '',
        );
        expect(token.hasRefreshToken, isFalse);
      });
    });

    group('header', () {
      test('Should return Authorization Bearer header', () {
        final token = TidalAuthToken(
          accessToken: 'my-access-token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
        );

        expect(token.header, {'Authorization': 'Bearer my-access-token'});
      });
    });

    group('copyWith', () {
      test('Should override specified fields', () {
        final original = TidalAuthToken(
          accessToken: 'old',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
        );

        final result = original.copyWith(accessToken: 'new', expiresIn: 7200);

        expect(result.accessToken, 'new');
        expect(result.expiresIn, 7200);
        expect(result.tokenType, 'bearer');
        expect(result.createdAt, DateTime(2025));
      });

      test('Should preserve all fields when none are overridden', () {
        final original = TidalAuthToken(
          accessToken: 'token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
          refreshToken: 'refresh',
          clientId: 'client-id',
          level: TidalTokenLevel.user,
        );

        final result = original.copyWith();

        expect(result.accessToken, 'token');
        expect(result.tokenType, 'bearer');
        expect(result.expiresIn, 3600);
        expect(result.createdAt, DateTime(2025));
        expect(result.refreshToken, 'refresh');
        expect(result.clientId, 'client-id');
        expect(result.level, TidalTokenLevel.user);
      });
    });

    group('Equatable', () {
      test('Should be equal when all fields match', () {
        final a = TidalAuthToken(
          accessToken: 'token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
        );
        final b = TidalAuthToken(
          accessToken: 'token',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
        );

        expect(a, equals(b));
      });

      test('Should not be equal when fields differ', () {
        final a = TidalAuthToken(
          accessToken: 'token-a',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
        );
        final b = TidalAuthToken(
          accessToken: 'token-b',
          tokenType: 'bearer',
          expiresIn: 3600,
          createdAt: DateTime(2025),
        );

        expect(a, isNot(equals(b)));
      });
    });
  });
}
