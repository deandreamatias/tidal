import 'tidal_auth_token.dart';

/// Abstract interface for providing authentication credentials to the TIDAL API.
///
/// Implementations of this interface handle the details of obtaining or
/// refreshing OAuth tokens, allowing consumers to remain decoupled from
/// the specific authentication strategy.
///
/// See also:
///
///  * [TokenRepository], which manages the full token lifecycle.
///  * [RefreshCoordinator], which prevents concurrent refresh requests.
abstract class CredentialsProvider {
  /// Returns a valid [TidalAuthToken], refreshing or acquiring one if necessary.
  ///
  /// The [apiErrorSubStatus] parameter, when non-null, signals that a previous
  /// API request failed with a specific authentication sub-status code,
  /// prompting the implementation to refresh the token before returning.
  Future<TidalAuthToken> getCredentials({String? apiErrorSubStatus});
}
