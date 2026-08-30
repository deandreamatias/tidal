/// Rate limit information from TIDAL API response headers.
class TidalRateLimit {
  /// The number of tokens remaining in the current window.
  final int remaining;

  /// The maximum burst capacity of the rate limiter.
  final int burstCapacity;

  /// The rate at which tokens are replenished, in tokens per second.
  final int replenishRate;

  /// The number of tokens requested for this call.
  final int requestedTokens;

  const TidalRateLimit({
    required this.remaining,
    required this.burstCapacity,
    required this.replenishRate,
    required this.requestedTokens,
  });

  /// Creates a [TidalRateLimit] from TIDAL API response headers.
  ///
  /// Parses the `x-ratelimit-*` headers to extract rate limit values.
  factory TidalRateLimit.fromHeaders(Map<String, String> headers) {
    return TidalRateLimit(
      remaining: int.tryParse(headers['x-ratelimit-remaining'] ?? '') ?? 0,
      burstCapacity:
          int.tryParse(headers['x-ratelimit-burst-capacity'] ?? '') ?? 0,
      replenishRate:
          int.tryParse(headers['x-ratelimit-replenish-rate'] ?? '') ?? 0,
      requestedTokens:
          int.tryParse(headers['x-ratelimit-requested-tokens'] ?? '') ?? 0,
    );
  }
}
