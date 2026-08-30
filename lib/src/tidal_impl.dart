import 'package:http/http.dart' as http;

import 'album/album_api.dart';
import 'artist/artist_api.dart';
import 'authorization/tidal_auth_token.dart';
import 'authorization/token_repository.dart';
import 'search/search_api.dart';
import 'tidal_base.dart';
import 'track/track_api.dart';
import 'video/video_api.dart';

/// An implementation of the [Tidal] interface.
///
/// Wires together the individual API implementations and manages
/// the underlying HTTP client lifecycle.
class TidalImpl implements Tidal {
  /// The [ArtistAPI] implementation for artist-related operations.
  final ArtistAPI artistAPI;

  /// The [AlbumAPI] implementation for album-related operations.
  final AlbumAPI albumAPI;

  /// The [TrackAPI] implementation for track-related operations.
  final TrackAPI trackAPI;

  /// The [VideoAPI] implementation for video-related operations.
  final VideoAPI videoAPI;

  /// The [SearchAPI] implementation for search operations.
  final SearchAPI searchAPI;

  /// The HTTP client shared by all API implementations.
  final http.Client client;

  /// Creates a [TidalImpl] with the given API implementations and HTTP
  /// [client].
  TidalImpl({
    required this.artistAPI,
    required this.albumAPI,
    required this.trackAPI,
    required this.videoAPI,
    required this.searchAPI,
    required this.client,
  });

  @override
  ArtistAPI get artist => artistAPI;

  @override
  AlbumAPI get album => albumAPI;

  @override
  TrackAPI get track => trackAPI;

  @override
  VideoAPI get video => videoAPI;

  @override
  SearchAPI get search => searchAPI;

  /// Closes the underlying HTTP client, releasing associated resources.
  @override
  void dispose() => client.close();
}

/// Initializes and sets up a Tidal instance for making API requests.
Future<Tidal> initializeImpl({
  required String clientId,
  required String clientSecret,
}) async {
  final client = http.Client();

  final tokenRepository = TokenRepository(
    client: client,
    clientId: clientId,
    clientSecret: clientSecret,
  );

  final tidalAuthToken = await tokenRepository.getCredentials();

  return _createTidal(
    client: client,
    tidalAuthToken: tidalAuthToken,
  );
}

/// Initializes a Tidal instance with an existing [CredentialsProvider].
Future<Tidal> initializeImplWithCredentials({
  required CredentialsProvider credentialsProvider,
}) async {
  final client = http.Client();

  final tidalAuthToken = await credentialsProvider.getCredentials();

  return _createTidal(
    client: client,
    tidalAuthToken: tidalAuthToken,
  );
}

Tidal _createTidal({
  required http.Client client,
  required TidalAuthToken tidalAuthToken,
}) {
  final artistAPI = ArtistAPIImpl(client: client, tidalAuthToken: tidalAuthToken);
  final albumAPI = AlbumAPIImpl(client: client, tidalAuthToken: tidalAuthToken);
  final trackAPI = TrackAPIImpl(client: client, tidalAuthToken: tidalAuthToken);
  final videoAPI = VideoAPIImpl(client: client, tidalAuthToken: tidalAuthToken);
  final searchAPI = SearchAPIImpl(client: client, tidalAuthToken: tidalAuthToken);

  return TidalImpl(
    artistAPI: artistAPI,
    albumAPI: albumAPI,
    trackAPI: trackAPI,
    videoAPI: videoAPI,
    searchAPI: searchAPI,
    client: client,
  );
}
