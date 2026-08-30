import 'package:test/test.dart';
import 'package:tidal/src/types/tidal_rate_limit.dart';

void main() {
  group('TidalRateLimit', () {
    group('fromHeaders', () {
      test('Should parse all headers with valid values', () {
        // Arrange
        final headers = {
          'x-ratelimit-remaining': '100',
          'x-ratelimit-burst-capacity': '200',
          'x-ratelimit-replenish-rate': '10',
          'x-ratelimit-requested-tokens': '1',
        };

        // Act
        final result = TidalRateLimit.fromHeaders(headers);

        // Assert
        expect(result.remaining, 100);
        expect(result.burstCapacity, 200);
        expect(result.replenishRate, 10);
        expect(result.requestedTokens, 1);
      });

      test('Should default to 0 for missing headers', () {
        // Arrange
        final headers = <String, String>{};

        // Act
        final result = TidalRateLimit.fromHeaders(headers);

        // Assert
        expect(result.remaining, 0);
        expect(result.burstCapacity, 0);
        expect(result.replenishRate, 0);
        expect(result.requestedTokens, 0);
      });

      test('Should default to 0 for non-numeric header values', () {
        // Arrange
        final headers = {
          'x-ratelimit-remaining': 'abc',
          'x-ratelimit-burst-capacity': 'not-a-number',
          'x-ratelimit-replenish-rate': '',
          'x-ratelimit-requested-tokens': '1.5',
        };

        // Act
        final result = TidalRateLimit.fromHeaders(headers);

        // Assert
        expect(result.remaining, 0);
        expect(result.burstCapacity, 0);
        expect(result.replenishRate, 0);
        expect(result.requestedTokens, 0);
      });

      test('Should handle negative values', () {
        // Arrange
        final headers = {
          'x-ratelimit-remaining': '-1',
          'x-ratelimit-burst-capacity': '-100',
          'x-ratelimit-replenish-rate': '0',
          'x-ratelimit-requested-tokens': '5',
        };

        // Act
        final result = TidalRateLimit.fromHeaders(headers);

        // Assert
        expect(result.remaining, -1);
        expect(result.burstCapacity, -100);
        expect(result.replenishRate, 0);
        expect(result.requestedTokens, 5);
      });
    });
  });
}
