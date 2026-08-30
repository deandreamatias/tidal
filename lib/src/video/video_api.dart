import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../types/video/videos_multi_document.dart';
import '../types/video/videos_single_document.dart';
import 'get_multiple_videos_impl.dart';
import 'get_single_video_impl.dart';

/// An abstract class defining the methods for accessing Tidal video information.
abstract class VideoAPI {
  /// Retrieves a single Tidal video based on its unique ID.
  ///
  /// {@macro tidal.param.id}
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  Future<VideosSingleResourceDataDocument> getSingleVideo({
    required String id,
    required String countryCode,
    List<String> include = const ['artists', 'albums'],
  });

  /// Retrieves multiple Tidal videos based on their unique IDs.
  ///
  /// The [ids] parameter accepts a list of video identifiers to fetch
  /// in a single request.
  ///
  /// {@macro tidal.param.countryCode}
  Future<VideosMultiResourceDataDocument> getMultipleVideos({
    required List<String> ids,
    required String countryCode,
  });
}

/// An implementation of the [VideoAPI] interface for accessing Tidal video information.
///
/// Delegates each operation to a corresponding implementation function,
/// passing along the HTTP [client] and [tidalAuthToken] for authentication.
class VideoAPIImpl implements VideoAPI {
  /// The HTTP client used for API requests.
  final http.Client client;

  /// The authentication token for the TIDAL API.
  final TidalAuthToken tidalAuthToken;

  /// Creates a [VideoAPIImpl] with the given HTTP [client] and
  /// [tidalAuthToken].
  const VideoAPIImpl({required this.client, required this.tidalAuthToken});

  @override
  Future<VideosMultiResourceDataDocument> getMultipleVideos({
    required List<String> ids,
    required String countryCode,
  }) => getMultipleVideosImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    ids: ids,
    countryCode: countryCode,
  );

  @override
  Future<VideosSingleResourceDataDocument> getSingleVideo({
    required String id,
    required String countryCode,
    List<String> include = const ['artists', 'albums'],
  }) => getSingleVideoImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    id: id,
    countryCode: countryCode,
    include: include,
  );
}
