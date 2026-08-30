import 'package:http/http.dart' as http;
import 'package:http/testing.dart' as http_testing;
import 'package:test/test.dart';
import 'package:tidal/src/authorization/refresh_coordinator.dart';
import 'package:tidal/src/authorization/token_repository.dart';

void main() {
  group('RefreshCoordinator', () {
    test('Should delegate to repository on single call', () async {
      final client = http_testing.MockClient((request) async {
        return http.Response(
          '{"access_token":"token","token_type":"bearer","expires_in":3600}',
          200,
        );
      });
      final repo = TokenRepository(
        client: client,
        clientId: 'id',
        clientSecret: 'secret',
      );
      final coordinator = RefreshCoordinator(repository: repo);

      final result = await coordinator.getCredentials();

      expect(result.accessToken, 'token');
    });

    test('Should share same future for concurrent calls', () async {
      var callCount = 0;
      final client = http_testing.MockClient((request) async {
        callCount++;
        await Future<void>.delayed(const Duration(milliseconds: 50));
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
      final coordinator = RefreshCoordinator(repository: repo);

      final results = await Future.wait([
        coordinator.getCredentials(),
        coordinator.getCredentials(),
        coordinator.getCredentials(),
      ]);

      expect(callCount, 1);
      for (final result in results) {
        expect(result.accessToken, 'token-1');
      }
    });

    test('Should start new request after previous completes', () async {
      var callCount = 0;
      final client = http_testing.MockClient((request) async {
        callCount++;
        return http.Response(
          '{"access_token":"token-$callCount","token_type":"bearer","expires_in":1}',
          200,
        );
      });
      final repo = TokenRepository(
        client: client,
        clientId: 'id',
        clientSecret: 'secret',
      );
      final coordinator = RefreshCoordinator(repository: repo);

      final result1 = await coordinator.getCredentials();
      expect(result1.accessToken, 'token-1');
      expect(callCount, 1);

      final result2 = await coordinator.getCredentials(
        apiErrorSubStatus: '11003',
      );
      expect(result2.accessToken, isNotEmpty);
    });

    test('Should clear pending state after error so next call works', () async {
      var callCount = 0;
      final responses = <int, http.Response>{
        1: http.Response('error', 500),
        2: http.Response(
          '{"access_token":"recovered","token_type":"bearer","expires_in":3600}',
          200,
        ),
      };
      final client = http_testing.MockClient((request) async {
        callCount++;
        final response = responses[callCount];
        if (response != null) return response;
        return http.Response('', 500);
      });
      final repo = TokenRepository(
        client: client,
        clientId: 'id',
        clientSecret: 'secret',
      );
      final coordinator = RefreshCoordinator(repository: repo);

      // First call fails
      try {
        await coordinator.getCredentials();
        fail('Expected exception');
      } catch (e) {
        expect(e, isA<Exception>());
      }

      expect(callCount, 1);

      // Second call should start fresh (pending state was cleared)
      final result = await coordinator.getCredentials();
      expect(result.accessToken, 'recovered');
      expect(callCount, 2);
    });
  });
}
