import 'package:tidal/tidal.dart';

/// The ISO 3166-1 alpha-2 country code used by every request in this example.
const _countryCode = 'US';

/// Example TIDAL catalog identifiers (US catalog).
const _exampleArtistId = '7804'; // JAY Z
const _exampleAlbumId = '251380836'; // RENAISSANCE by Beyoncé
const _exampleTrackId = '251380837'; // AMERICA HAS A PROBLEM
const _exampleVideoId = '75623239'; // Kill Jay Z

/// IDs harvested from a catalog search, fed into the multi-resource calls.
typedef _HarvestedIds = ({
  List<String> albums,
  List<String> artists,
  List<String> tracks,
  List<String> videos,
});

void main(List<String> args) async {
  // Declare your Tidal api credentials.
  // This is just an example, store your credentials safely.
  final tidalClientId = String.fromEnvironment('TIDAL_CLIENT_ID');
  final tidalClientSecret = String.fromEnvironment('TIDAL_CLIENT_SECRET');

  // Setup the tidal client.
  final tidal = await Tidal.initialize(
    clientId: tidalClientId,
    clientSecret: tidalClientSecret,
  );

  try {
    // Run a catalog search first: it returns real IDs that feed the
    // remaining examples, so you never have to hardcode extra values.
    final ids = await _searchForIds(tidal);

    await _artistExamples(tidal, ids);
    await _albumExamples(tidal, ids);
    await _trackExamples(tidal, ids);
    await _videoExamples(tidal, ids);
    await _paginationExample(tidal);
    await _errorHandlingExample(tidal);
  } finally {
    // Make sure to dispose the client when you're done.
    tidal.dispose();
  }
}

/// Prints a section header so the output is easy to follow.
void _printSection(String title) {
  print('\n=== $title ===');
}

/// Returns up to [limit] IDs from a to-many [RelationshipData].
List<String> _takeIds(RelationshipData? relationship, {int limit = 2}) {
  final ids = relationship?.data.map((identifier) => identifier.id).toList();
  if (ids == null || ids.isEmpty) return const [];
  return ids.take(limit).toList();
}

/// Searches the catalog and returns real IDs from the results.
Future<_HarvestedIds> _searchForIds(Tidal tidal) async {
  _printSection('Search the catalog');

  final results = await tidal.search.searchForCatalogItems(
    query: 'jay z',
    countryCode: _countryCode,
  );

  final result = results.data.first;
  final attributes = result.attributes;

  print('Query: ${attributes?.query}');
  if (attributes?.didYouMean != null) {
    print('Did you mean: ${attributes?.didYouMean}');
  }

  final relationship = result.relationships;
  print('Albums found: ${relationship?.albums?.data.length ?? 0}');
  print('Artists found: ${relationship?.artists?.data.length ?? 0}');
  print('Tracks found: ${relationship?.tracks?.data.length ?? 0}');
  print('Videos found: ${relationship?.videos?.data.length ?? 0}');

  // Harvest up to two real IDs per resource type for the examples below.
  return (
    albums: _takeIds(relationship?.albums),
    artists: _takeIds(relationship?.artists),
    tracks: _takeIds(relationship?.tracks),
    videos: _takeIds(relationship?.videos),
  );
}

/// Demonstrates every method of the [ArtistAPI].
Future<void> _artistExamples(Tidal tidal, _HarvestedIds ids) async {
  _printSection('Artist');

  // Fetch a single artist, side-loading related resources with `include`.
  final singleArtist = await tidal.artist.getSingleArtist(
    id: _exampleArtistId,
    countryCode: _countryCode,
    include: ['albums', 'similarArtists'],
  );
  print('Single artist: ${singleArtist.data.attributes?.name}');
  print(
    'Artist albums (relationship): '
    '${singleArtist.data.relationships?.albums?.data.length ?? 0}',
  );
  print('Side-loaded resources: ${singleArtist.included?.length ?? 0}');

  // Fetch multiple artists in one request, using IDs from the search above.
  final artistIds = ids.artists.isNotEmpty ? ids.artists : [_exampleArtistId];
  final multipleArtists = await tidal.artist.getMultipleArtists(
    ids: artistIds,
    countryCode: _countryCode,
  );
  print(
    'Multiple artists: '
    '${multipleArtists.data.map((a) => a.attributes?.name).join(', ')}',
  );

  // Fetch artists similar to the example artist.
  final similarArtists = await tidal.artist.getSimilarArtistsForGivenArtist(
    id: _exampleArtistId,
    countryCode: _countryCode,
  );
  print(
    'Similar artists (first 5 ids): '
    '${similarArtists.data.take(5).map((r) => r.id).join(', ')}',
  );
}

/// Demonstrates every method of the [AlbumAPI].
Future<void> _albumExamples(Tidal tidal, _HarvestedIds ids) async {
  _printSection('Album');

  // Fetch a single album.
  final singleAlbum = await tidal.album.getSingleAlbum(
    albumId: _exampleAlbumId,
    countryCode: _countryCode,
  );
  print('Single album: ${singleAlbum.data.attributes?.title}');
  print(
    'Artist count (relationship): '
    '${singleAlbum.data.relationships?.artists?.data.length ?? 0}',
  );

  // Fetch albums by their barcode (UPC/EAN), using the barcode from the
  // album we just fetched so it is guaranteed to exist.
  final barcodeId = singleAlbum.data.attributes?.barcodeId ?? '';
  if (barcodeId.isNotEmpty) {
    final byBarcode = await tidal.album.getAlbumsByBarcodeId(
      barcodeId: barcodeId,
      countryCode: _countryCode,
    );
    print(
      'Albums for barcode $barcodeId: '
      '${byBarcode.data.map((a) => a.attributes?.title).join(', ')}',
    );
  }

  // Fetch multiple albums in one request, using IDs from the search above.
  final albumIds = ids.albums.isNotEmpty ? ids.albums : [_exampleAlbumId];
  final multipleAlbums = await tidal.album.getMultipleAlbums(
    ids: albumIds,
    countryCode: _countryCode,
  );
  print(
    'Multiple albums: '
    '${multipleAlbums.data.map((a) => a.attributes?.title).join(', ')}',
  );

  // Fetch every album of an artist.
  final artistAlbums = await tidal.album.getAlbumsByArtist(
    artistId: _exampleArtistId,
    countryCode: _countryCode,
  );
  print(
    'Albums by artist (${artistAlbums.data.length}): '
    '${artistAlbums.data.map((a) => a.attributes?.title).join(', ')}',
  );

  // Fetch albums similar to the example album.
  final similarAlbums = await tidal.album.getSimilarAlbumsForGivenAlbum(
    id: _exampleAlbumId,
    countryCode: _countryCode,
  );
  print(
    'Similar albums (${similarAlbums.data.length}): '
    '${similarAlbums.data.map((r) => r.id).join(', ')}',
  );

  // Fetch the tracks/videos contained in an album.
  final albumItems = await tidal.album.getAlbumItems(
    albumId: _exampleAlbumId,
    countryCode: _countryCode,
  );
  print(
    'Album items (${albumItems.data.length}): '
    '${albumItems.data.map((r) => '${r.type} ${r.id}').join(', ')}',
  );
}

/// Demonstrates every method of the [TrackAPI].
Future<void> _trackExamples(Tidal tidal, _HarvestedIds ids) async {
  _printSection('Track');

  // Fetch a single track.
  final singleTrack = await tidal.track.getSingleTrack(
    id: _exampleTrackId,
    countryCode: _countryCode,
  );
  final trackAttributes = singleTrack.data.attributes;
  print('Single track: ${trackAttributes?.title}');
  print('Duration: ${trackAttributes?.duration}');
  print('Explicit: ${trackAttributes?.explicit}');
  print('Side-loaded resources: ${singleTrack.included?.length ?? 0}');

  // Fetch multiple tracks in one request, using IDs from the search above.
  final trackIds = ids.tracks.isNotEmpty ? ids.tracks : [_exampleTrackId];
  final multipleTracks = await tidal.track.getMultipleTracks(
    ids: trackIds,
    countryCode: _countryCode,
  );
  print(
    'Multiple tracks: '
    '${multipleTracks.data.map((t) => t.attributes?.title).join(', ')}',
  );

  // Fetch tracks similar to the example track.
  final similarTracks = await tidal.track.getSimilarTracksForGivenTrack(
    id: _exampleTrackId,
    countryCode: _countryCode,
  );
  print(
    'Similar tracks (${similarTracks.data.length}): '
    '${similarTracks.data.map((r) => r.id).join(', ')}',
  );
}

/// Demonstrates every method of the [VideoAPI].
Future<void> _videoExamples(Tidal tidal, _HarvestedIds ids) async {
  _printSection('Video');

  // Fetch a single video.
  final singleVideo = await tidal.video.getSingleVideo(
    id: _exampleVideoId,
    countryCode: _countryCode,
  );
  print('Single video: ${singleVideo.data.attributes?.title}');

  // Fetch multiple videos in one request, using IDs from the search above.
  final videoIds = ids.videos.isNotEmpty ? ids.videos : [_exampleVideoId];
  final multipleVideos = await tidal.video.getMultipleVideos(
    ids: videoIds,
    countryCode: _countryCode,
  );
  print(
    'Multiple videos: '
    '${multipleVideos.data.map((v) => v.attributes?.title).join(', ')}',
  );
}

/// Shows how to walk through pages with the cursor returned in `links`.
Future<void> _paginationExample(Tidal tidal) async {
  _printSection('Pagination');

  String? cursor;
  var page = 0;

  // Follow the `next` cursor until there are no more pages.
  do {
    final response = await tidal.album.getAlbumsByArtist(
      artistId: _exampleArtistId,
      countryCode: _countryCode,
      cursor: cursor,
    );
    page++;
    print(
      'Page $page (${response.data.length} albums): '
      '${response.data.map((a) => a.attributes?.title).join(', ')}',
    );
    cursor = response.links?.nextCursor;
  } while (cursor != null && page < 2);
}

/// Shows how errors are returned as a [TidalApiErrorDocument].
Future<void> _errorHandlingExample(Tidal tidal) async {
  _printSection('Error handling');

  // Ask for an artist that does not exist to trigger an API error document.
  try {
    await tidal.artist.getSingleArtist(
      id: 'not-a-real-id',
      countryCode: _countryCode,
    );
  } on TidalApiErrorDocument catch (error) {
    final firstError = error.errors.first;
    print('Tidal API error:');
    print('  Status: ${firstError.status}');
    print('  Code: ${firstError.code}');
    print('  Detail: ${firstError.detail}');
  }
}
