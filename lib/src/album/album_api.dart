import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../types/album/albums_items_multi_relationship_document.dart';
import '../types/album/albums_multi_document.dart';
import '../types/album/albums_multi_relationship_document.dart';
import '../types/album/albums_single_document.dart';
import 'get_album_items_impl.dart';
import 'get_albums_by_artist_impl.dart';
import 'get_albums_by_barcode_id_impl.dart';
import 'get_multiple_albums_impl.dart';
import 'get_similar_albums_for_given_album_impl.dart';
import 'get_single_album_impl.dart';

/// An abstract class that defines the contract for interacting with Tidal album-related operations.
abstract class AlbumAPI {
  /// Retrieves a single album by its ID from Tidal.
  ///
  /// {@macro tidal.param.id}
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  Future<AlbumsSingleResourceDataDocument> getSingleAlbum({
    required String albumId,
    required String countryCode,
    List<String> include = const ['artists'],
  });

  /// Fetches multiple albums by their IDs from Tidal.
  ///
  /// The [ids] parameter accepts a list of album identifiers to fetch
  /// in a single request.
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  Future<AlbumsMultiResourceDataDocument> getMultipleAlbums({
    required List<String> ids,
    required String countryCode,
    List<String> include = const ['artists'],
  });

  /// Fetches multiple albums by their barcode identifier from Tidal.
  ///
  /// The [barcodeId] is the UPC/EAN barcode associated with the album.
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  Future<AlbumsMultiResourceDataDocument> getAlbumsByBarcodeId({
    required String barcodeId,
    required String countryCode,
    List<String> include = const ['artists'],
  });

  /// Fetches multiple albums by a specific artist from Tidal.
  ///
  /// The [artistId] is the unique identifier of the artist whose albums
  /// to retrieve.
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  ///
  /// {@macro tidal.param.cursor}
  Future<AlbumsMultiResourceDataDocument> getAlbumsByArtist({
    required String artistId,
    required String countryCode,
    List<String> include = const ['artists'],
    String? cursor,
  });

  /// Retrieves a list of similar albums for a given album.
  ///
  /// {@macro tidal.param.id}
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.cursor}
  Future<AlbumsMultiRelationshipDataDocument> getSimilarAlbumsForGivenAlbum({
    required String id,
    required String countryCode,
    String? cursor,
  });

  /// Retrieves the items (tracks/videos) of an album.
  ///
  /// The [albumId] is the unique identifier of the album.
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.cursor}
  Future<AlbumsItemsMultiRelationshipDataDocument> getAlbumItems({
    required String albumId,
    required String countryCode,
    String? cursor,
  });
}

/// An implementation of the [AlbumAPI] interface that interacts with the Tidal API.
///
/// Delegates each operation to a corresponding implementation function,
/// passing along the HTTP [client] and [tidalAuthToken] for authentication.
class AlbumAPIImpl implements AlbumAPI {
  /// The HTTP client used for API requests.
  final http.Client client;

  /// The authentication token for the TIDAL API.
  final TidalAuthToken tidalAuthToken;

  /// Creates an [AlbumAPIImpl] with the given HTTP [client] and
  /// [tidalAuthToken].
  const AlbumAPIImpl({required this.client, required this.tidalAuthToken});

  @override
  Future<AlbumsSingleResourceDataDocument> getSingleAlbum({
    required String albumId,
    required String countryCode,
    List<String> include = const ['artists'],
  }) => getSingleAlbumImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    id: albumId,
    countryCode: countryCode,
    include: include,
  );

  @override
  Future<AlbumsMultiResourceDataDocument> getMultipleAlbums({
    required List<String> ids,
    required String countryCode,
    List<String> include = const ['artists'],
  }) => getMultipleAlbumsImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    ids: ids,
    countryCode: countryCode,
    include: include,
  );

  @override
  Future<AlbumsMultiResourceDataDocument> getAlbumsByBarcodeId({
    required String barcodeId,
    required String countryCode,
    List<String> include = const ['artists'],
  }) => getAlbumsByBarcodeIdImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    barcodeId: barcodeId,
    countryCode: countryCode,
    include: include,
  );

  @override
  Future<AlbumsMultiResourceDataDocument> getAlbumsByArtist({
    required String artistId,
    required String countryCode,
    List<String> include = const ['artists'],
    String? cursor,
  }) => getAlbumsByArtistImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    artistId: artistId,
    countryCode: countryCode,
    include: include,
    cursor: cursor,
  );

  @override
  Future<AlbumsMultiRelationshipDataDocument> getSimilarAlbumsForGivenAlbum({
    required String id,
    required String countryCode,
    String? cursor,
  }) => getSimilarAlbumsForGivenAlbumImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    id: id,
    countryCode: countryCode,
    cursor: cursor,
  );

  @override
  Future<AlbumsItemsMultiRelationshipDataDocument> getAlbumItems({
    required String albumId,
    required String countryCode,
    String? cursor,
  }) => getAlbumItemsImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    albumId: albumId,
    countryCode: countryCode,
    cursor: cursor,
  );
}
