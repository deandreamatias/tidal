import 'album/album_api.dart';
import 'artist/artist_api.dart';
import 'authorization/credentials_provider.dart';
import 'search/search_api.dart';
import 'tidal_impl.dart';
import 'track/track_api.dart';
import 'video/video_api.dart';

export 'album/album_api.dart' show AlbumAPI;
export 'artist/artist_api.dart' show ArtistAPI;
export 'authorization/credentials_provider.dart' show CredentialsProvider;
export 'search/search_api.dart' show SearchAPI;
export 'track/track_api.dart' show TrackAPI;
export 'video/video_api.dart' show VideoAPI;

/// The entry point for interacting with the Tidal service.
///
/// The [Tidal] class provides access to different aspects of the Tidal service
/// through its [ArtistAPI], [AlbumAPI], [TrackAPI], [VideoAPI], and [SearchAPI]
/// properties. It allows you to initialize and set up a Tidal instance for making
/// API requests and provides a method to dispose of the instance when it's no
/// longer needed.
abstract class Tidal {
  /// Provides access to artist-related operations through the [ArtistAPI] interface.
  ArtistAPI get artist;

  /// Provides access to album-related operations through the [AlbumAPI] interface.
  AlbumAPI get album;

  /// Provides access to track-related operations through the [TrackAPI] interface.
  TrackAPI get track;

  /// Provides access to video-related operations through the [VideoAPI] interface.
  VideoAPI get video;

  /// Provides access to search-related operations through the [SearchAPI] interface.
  SearchAPI get search;

  /// Initializes and sets up a Tidal instance for making API requests.
  ///
  /// Parameters:
  /// - [clientId]: The client ID for authentication.
  /// - [clientSecret]: The client secret for authentication.
  ///
  /// Returns a [Tidal] instance for interacting with the Tidal service.
  static Future<Tidal> initialize({
    required String clientId,
    required String clientSecret,
  }) => initializeImpl(clientId: clientId, clientSecret: clientSecret);

  /// Initializes a Tidal instance with an existing [CredentialsProvider].
  ///
  /// This allows custom token management (e.g., user-level OAuth flows,
  /// token persistence, or token refresh strategies).
  static Future<Tidal> initializeWithCredentials({
    required CredentialsProvider credentialsProvider,
  }) => initializeImplWithCredentials(
    credentialsProvider: credentialsProvider,
  );

  /// Disposes the Tidal instance, releasing any resources associated with it.
  void dispose();
}
