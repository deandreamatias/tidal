import 'package:equatable/equatable.dart';

/// The authentication level of a TIDAL token.
enum TidalTokenLevel {
  /// No authentication.
  basic,

  /// Client credentials flow, no user context.
  client,

  /// User authorization flow, personalized access.
  user,
}

/// An OAuth 2.0 token for authenticating with the TIDAL API.
///
/// Encapsulates the access token, refresh metadata, and helper
/// methods for expiry checks and HTTP header generation.
class TidalAuthToken extends Equatable {
  /// The opaque access token string sent in the `Authorization` header.
  final String accessToken;

  /// The token type, typically `"bearer"`.
  final String tokenType;

  /// The number of seconds after [createdAt] when the token expires.
  final int expiresIn;

  /// The [DateTime] at which this token was created.
  final DateTime createdAt;

  /// An optional refresh token used to obtain a new access token
  /// without re-authenticating.
  final String? refreshToken;

  /// The client ID that was used to obtain this token.
  final String? clientId;

  /// The authentication level of this token.
  final TidalTokenLevel level;

  /// Creates a [TidalAuthToken] with explicit values for all fields.
  const TidalAuthToken({
    required this.accessToken,
    required this.tokenType,
    required this.expiresIn,
    required this.createdAt,
    this.refreshToken,
    this.clientId,
    this.level = TidalTokenLevel.client,
  });

  /// Creates a [TidalAuthToken] from a JSON map obtained from the
  /// TIDAL token endpoint.
  ///
  /// The [createdAt] timestamp should be captured at the moment the
  /// token response is received. The [clientId] is optional and
  /// recorded for bookkeeping purposes.
  TidalAuthToken.fromJson({
    required Map<String, dynamic> json,
    required this.createdAt,
    this.clientId,
  }) : accessToken = json['access_token'] ?? '',
       tokenType = json['token_type'] ?? 'bearer',
        expiresIn = switch (json['expires_in']) {
          final String value => int.tryParse(value) ?? 0,
          final int value => value,
          _ => 0,
        },
       refreshToken = json['refresh_token'],
       level = json['user_id'] != null
           ? TidalTokenLevel.user
           : TidalTokenLevel.client;

  /// The [DateTime] at which this token expires.
  DateTime get expiresAt => createdAt.add(Duration(seconds: expiresIn));

  /// Whether the token has expired, with a 60-second buffer.
  bool get isExpired =>
      DateTime.now().isAfter(expiresAt.subtract(const Duration(seconds: 60)));

  /// Whether this token includes a non-empty refresh token.
  bool get hasRefreshToken => refreshToken != null && refreshToken!.isNotEmpty;

  /// Authorization header map for HTTP requests.
  Map<String, String> get header => {'Authorization': 'Bearer $accessToken'};

  /// Returns a new [TidalAuthToken] with the given fields replaced.
  ///
  /// Non-null parameters override the corresponding field; null
  /// parameters preserve the existing value.
  TidalAuthToken copyWith({
    String? accessToken,
    String? tokenType,
    int? expiresIn,
    DateTime? createdAt,
    String? refreshToken,
    String? clientId,
    TidalTokenLevel? level,
  }) {
    return TidalAuthToken(
      accessToken: accessToken ?? this.accessToken,
      tokenType: tokenType ?? this.tokenType,
      expiresIn: expiresIn ?? this.expiresIn,
      createdAt: createdAt ?? this.createdAt,
      refreshToken: refreshToken ?? this.refreshToken,
      clientId: clientId ?? this.clientId,
      level: level ?? this.level,
    );
  }

  @override
  List<Object?> get props => [
    accessToken,
    tokenType,
    expiresIn,
    createdAt,
    refreshToken,
    clientId,
    level,
  ];
}
