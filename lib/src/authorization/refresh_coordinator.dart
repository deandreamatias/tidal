import 'dart:async';

import 'tidal_auth_token.dart';
import 'token_repository.dart';

/// Prevents concurrent token refresh requests from multiple simultaneous callers.
///
/// When multiple callers need a fresh token at the same time (e.g., several
/// parallel API requests discovering their token is expired), this coordinator
/// ensures only one refresh request is issued and shares the result with all
/// waiting callers.
///
/// See also:
///
///  * [TokenRepository], which performs the actual token operations.
///  * [CredentialsProvider], the interface this class implements.
class RefreshCoordinator {
  final TokenRepository _repository;
  Completer<TidalAuthToken>? _pendingRefresh;

  /// Creates a [RefreshCoordinator] backed by the given [TokenRepository].
  RefreshCoordinator({required this._repository});

  /// Returns a valid [TidalAuthToken], deduplicating concurrent refresh attempts.
  ///
  /// The [apiErrorSubStatus] parameter, when non-null, signals that a
  /// previous API request failed with a specific authentication sub-status
  /// code, prompting a token refresh before returning.
  Future<TidalAuthToken> getCredentials({String? apiErrorSubStatus}) async {
    if (_pendingRefresh != null && !_pendingRefresh!.isCompleted) {
      return _pendingRefresh!.future;
    }

    _pendingRefresh = Completer<TidalAuthToken>();
    _pendingRefresh!.future.ignore();

    try {
      final token = await _repository.getCredentials(
        apiErrorSubStatus: apiErrorSubStatus,
      );
      _pendingRefresh!.complete(token);
      return token;
    } catch (e) {
      _pendingRefresh!.completeError(e);
      rethrow;
    } finally {
      _pendingRefresh = null;
    }
  }
}
