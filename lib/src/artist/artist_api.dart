import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../types/artist/artists_multi_document.dart';
import '../types/artist/artists_multi_relationship_document.dart';
import '../types/artist/artists_single_document.dart';
import 'get_multiple_artists_impl.dart';
import 'get_similar_artists_for_given_artist.dart';
import 'get_single_artist_impl.dart';

/// An abstract interface for accessing artist-related operations in the Tidal service.
abstract class ArtistAPI {
  /// Fetches information about a single artist based on their [id] and [countryCode].
  ///
  /// {@macro tidal.param.id}
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  Future<ArtistsSingleResourceDataDocument> getSingleArtist({
    required String id,
    required String countryCode,
    List<String> include = const [],
  });

  /// Fetches information about multiple artists based on their [ids] and [countryCode].
  ///
  /// The [ids] parameter accepts a list of artist identifiers to fetch
  /// in a single request.
  ///
  /// {@macro tidal.param.countryCode}
  Future<ArtistsMultiResourceDataDocument> getMultipleArtists({
    required List<String> ids,
    required String countryCode,
  });

  /// Retrieves a list of similar artists for a given artist.
  ///
  /// {@macro tidal.param.id}
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.cursor}
  Future<ArtistsMultiRelationshipDataDocument> getSimilarArtistsForGivenArtist({
    required String id,
    required String countryCode,
    String? cursor,
  });
}

/// An implementation of the [ArtistAPI] interface that interacts with the Tidal API.
///
/// Delegates each operation to a corresponding implementation function,
/// passing along the HTTP [client] and [tidalAuthToken] for authentication.
class ArtistAPIImpl implements ArtistAPI {
  /// The HTTP client used for API requests.
  final http.Client client;

  /// The authentication token for the TIDAL API.
  final TidalAuthToken tidalAuthToken;

  /// Creates an [ArtistAPIImpl] with the given HTTP [client] and
  /// [tidalAuthToken].
  const ArtistAPIImpl({required this.client, required this.tidalAuthToken});

  @override
  Future<ArtistsMultiResourceDataDocument> getMultipleArtists({
    required List<String> ids,
    required String countryCode,
  }) => getMultipleArtistsImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    ids: ids,
    countryCode: countryCode,
  );

  @override
  Future<ArtistsSingleResourceDataDocument> getSingleArtist({
    required String id,
    required String countryCode,
    List<String> include = const [],
  }) => getSingleArtistImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    id: id,
    countryCode: countryCode,
    include: include,
  );

  @override
  Future<ArtistsMultiRelationshipDataDocument> getSimilarArtistsForGivenArtist({
    required String id,
    required String countryCode,
    String? cursor,
  }) => getSimilarArtistsForGivenArtistImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    id: id,
    countryCode: countryCode,
    cursor: cursor,
  );
}
