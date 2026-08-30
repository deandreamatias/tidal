import 'dart:convert';

import 'package:http/http.dart' as http;

import 'credentials_provider.dart';
import 'tidal_auth_token.dart';

/// Manages the full OAuth 2.0 token lifecycle including acquisition, refresh, and upgrade.
///
/// This repository handles client-credentials token acquisition, token
/// refresh when a refresh token is available, and token upgrade when the
/// client secret changes. It implements [CredentialsProvider] so it can
/// be used with [RefreshCoordinator] or directly with the TIDAL client.
///
/// See also:
///
///  * [CredentialsProvider], the abstract interface this class implements.
///  * [RefreshCoordinator], which wraps this class to deduplicate
///    concurrent refresh requests.
class TokenRepository implements CredentialsProvider {
  final http.Client _client;
  final String _clientId;
  final String _clientSecret;
  String? _previousClientSecret;
  TidalAuthToken? _currentToken;

  /// Creates a [TokenRepository] with the given HTTP [client], [_clientId],
  /// and [_clientSecret].
  ///
  /// An optional [previousClientSecret] can be provided to trigger a
  /// one-time token upgrade when the secret has been rotated. An
  /// optional [_currentToken] may be supplied to seed the repository
  /// with an existing token.
  TokenRepository({
    required this._client,
    required this._clientId,
    required this._clientSecret,
    String? previousClientSecret,
    this._currentToken,
    // ignore: prefer_initializing_formals
  }) : _previousClientSecret = previousClientSecret;

  /// Returns a valid [TidalAuthToken], refreshing or acquiring one as needed.
  ///
  /// The [apiErrorSubStatus] parameter, when non-null, signals that a
  /// previous API request failed with a specific authentication sub-status
  /// code, prompting a token refresh before returning.
  @override
  Future<TidalAuthToken> getCredentials({String? apiErrorSubStatus}) async {
    if (_currentToken != null && !_currentToken!.isExpired) {
      return _currentToken!;
    }

    if (_previousClientSecret != null &&
        _previousClientSecret != _clientSecret) {
      return _upgradeToken();
    }

    if (apiErrorSubStatus != null ||
        (_currentToken != null && _currentToken!.isExpired)) {
      if (_currentToken != null && _currentToken!.hasRefreshToken) {
        return _refreshToken();
      }
    }

    return _getClientCredentials();
  }

  Future<TidalAuthToken> _getClientCredentials() async {
    final credentials = '$_clientId:$_clientSecret';
    final encodedCredentials = base64Encode(utf8.encode(credentials));
    final headers = {
      'Authorization': 'Basic $encodedCredentials',
      'Content-Type': 'application/x-www-form-urlencoded',
    };

    final response = await _client.post(
      Uri.parse('https://auth.tidal.com/v1/oauth2/token'),
      headers: headers,
      body: 'grant_type=client_credentials',
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to obtain client credentials: ${response.body}');
    }

    final json = _parseTokenResponseBody(response.body);

    _currentToken = TidalAuthToken.fromJson(
      json: json,
      createdAt: DateTime.now(),
      clientId: _clientId,
    );
    return _currentToken!;
  }

  Future<TidalAuthToken> _refreshToken() async {
    if (_currentToken == null || !_currentToken!.hasRefreshToken) {
      return _getClientCredentials();
    }

    final credentials = '$_clientId:$_clientSecret';
    final encodedCredentials = base64Encode(utf8.encode(credentials));
    final headers = {
      'Authorization': 'Basic $encodedCredentials',
      'Content-Type': 'application/x-www-form-urlencoded',
    };

    final response = await _client.post(
      Uri.parse('https://auth.tidal.com/v1/oauth2/token'),
      headers: headers,
      body:
          'grant_type=refresh_token&refresh_token=${_currentToken!.refreshToken}',
    );

    if (response.statusCode != 200) {
      return _getClientCredentials();
    }

    final json = _parseTokenResponseBody(response.body);

    _currentToken = TidalAuthToken.fromJson(
      json: json,
      createdAt: DateTime.now(),
      clientId: _clientId,
    );
    return _currentToken!;
  }

  Future<TidalAuthToken> _upgradeToken() async {
    final credentials = '$_clientId:$_clientSecret';
    final encodedCredentials = base64Encode(utf8.encode(credentials));
    final headers = {
      'Authorization': 'Basic $encodedCredentials',
      'Content-Type': 'application/x-www-form-urlencoded',
    };

    final body =
        'grant_type=update_client'
        '&client_id=$_clientId'
        '&client_secret=$_clientSecret';

    final response = await _client.post(
      Uri.parse('https://auth.tidal.com/v1/oauth2/token'),
      headers: headers,
      body: body,
    );

    if (response.statusCode != 200) {
      _previousClientSecret = null;
      return _getClientCredentials();
    }

    final json = _parseTokenResponseBody(response.body);

    _previousClientSecret = null;
    _currentToken = TidalAuthToken.fromJson(
      json: json,
      createdAt: DateTime.now(),
      clientId: _clientId,
    );
    return _currentToken!;
  }

  /// Parses a token endpoint response body.
  ///
  /// Tries JSON first (TIDAL's auth endpoint returns JSON), then
  /// falls back to URL-encoded form data for compatibility.
  Map<String, dynamic> _parseTokenResponseBody(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } on FormatException {
      // Body is not valid JSON, try form-encoded below.
    }

    return Map<String, dynamic>.from(Uri.splitQueryString(body));
  }
}
