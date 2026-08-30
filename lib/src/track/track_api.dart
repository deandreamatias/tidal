import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../types/track/tracks_multi_document.dart';
import '../types/track/tracks_multi_relationship_document.dart';
import '../types/track/tracks_single_document.dart';
import 'get_multiple_tracks_impl.dart';
import 'get_similar_tracks_for_given_track.dart';
import 'get_single_track_impl.dart';

/// An abstract class defining the methods for accessing Tidal track information.
abstract class TrackAPI {
  /// Retrieves a single Tidal track based on its unique ID.
  ///
  /// {@macro tidal.param.id}
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  Future<TracksSingleResourceDataDocument> getSingleTrack({
    required String id,
    required String countryCode,
    List<String> include = const ['artists', 'albums'],
  });

  /// Retrieves multiple Tidal tracks based on their unique IDs.
  ///
  /// The [ids] parameter accepts a list of track identifiers to fetch
  /// in a single request.
  ///
  /// {@macro tidal.param.countryCode}
  Future<TracksMultiResourceDataDocument> getMultipleTracks({
    required List<String> ids,
    required String countryCode,
  });

  /// Retrieves a list of similar tracks for a given track.
  ///
  /// {@macro tidal.param.id}
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.cursor}
  Future<TracksMultiRelationshipDataDocument> getSimilarTracksForGivenTrack({
    required String id,
    required String countryCode,
    String? cursor,
  });
}

/// An implementation of the [TrackAPI] interface for accessing Tidal track information.
///
/// Delegates each operation to a corresponding implementation function,
/// passing along the HTTP [client] and [tidalAuthToken] for authentication.
class TrackAPIImpl implements TrackAPI {
  /// The HTTP client used for API requests.
  final http.Client client;

  /// The authentication token for the TIDAL API.
  final TidalAuthToken tidalAuthToken;

  /// Creates a [TrackAPIImpl] with the given HTTP [client] and
  /// [tidalAuthToken].
  const TrackAPIImpl({required this.client, required this.tidalAuthToken});

  @override
  Future<TracksMultiResourceDataDocument> getMultipleTracks({
    required List<String> ids,
    required String countryCode,
  }) => getMultipleTracksImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    ids: ids,
    countryCode: countryCode,
  );

  @override
  Future<TracksSingleResourceDataDocument> getSingleTrack({
    required String id,
    required String countryCode,
    List<String> include = const ['artists', 'albums'],
  }) => getSingleTrackImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    id: id,
    countryCode: countryCode,
    include: include,
  );

  @override
  Future<TracksMultiRelationshipDataDocument> getSimilarTracksForGivenTrack({
    required String id,
    required String countryCode,
    String? cursor,
  }) => getSimilarTracksForGivenTrackImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    id: id,
    countryCode: countryCode,
    cursor: cursor,
  );
}
