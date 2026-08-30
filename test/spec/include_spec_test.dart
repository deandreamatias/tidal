import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tidal/src/album/get_albums_by_artist_impl.dart';
import 'package:tidal/src/album/get_albums_by_barcode_id_impl.dart';
import 'package:tidal/src/album/get_multiple_albums_impl.dart';
import 'package:tidal/src/album/get_single_album_impl.dart';
import 'package:tidal/src/artist/get_single_artist_impl.dart';
import 'package:tidal/src/authorization/tidal_auth_token.dart';
import 'package:tidal/src/search/search_for_catalog_items_impl.dart';
import 'package:tidal/src/track/get_single_track_impl.dart';
import 'package:tidal/src/video/get_single_video_impl.dart';

import '../helpers/spec_samples.dart';

TidalAuthToken _token() => TidalAuthToken(
  accessToken: 'accessToken',
  tokenType: 'tokenType',
  expiresIn: 86400,
  createdAt: DateTime(2023),
);

MockClient _mockClient(
  Set<String> history, {
  required String type,
  required bool single,
}) {
  final body = single
      ? {
          'data': {'id': '1', 'type': type},
        }
      : {
          'data': [
            {'id': '1', 'type': type},
          ],
        };
  return MockClient((request) async {
    history.add(request.url.toString());
    return Response(jsonEncode(body), 200);
  });
}

/// Asserts that the `include` parameters sent by [invoke] are a subset of the
/// options the OpenAPI fixture declares for [path].
Future<void> _validateInclude({
  required String path,
  required MockClient client,
  required Set<String> history,
  required Future<void> Function() invoke,
}) async {
  await invoke();
  final url = Uri.parse(history.single);
  final includes = (url.queryParameters['include'] ?? '')
      .split(',')
      .where((include) => include.isNotEmpty)
      .toList();
  final available = includeOptionsForPath(path);

  expect(
    available,
    isNotEmpty,
    reason: 'Fixture should declare options for $path',
  );
  for (final include in includes) {
    expect(
      available,
      contains(include),
      reason: 'Default include "$include" is not available for $path',
    );
  }
}

void main() {
  group('SDK default includes match the OpenAPI definition', () {
    test('searchForCatalogItems only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'searchResults', single: false);

      await _validateInclude(
        path: '/searchResults',
        client: client,
        history: history,
        invoke: () => searchForCatalogItemsImpl(
          client,
          tidalAuthToken: _token(),
          query: 'jayz',
          countryCode: 'US',
        ),
      );
    });

    test('getSingleAlbum only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'albums', single: true);

      await _validateInclude(
        path: '/albums/{id}',
        client: client,
        history: history,
        invoke: () => getSingleAlbumImpl(
          client,
          tidalAuthToken: _token(),
          id: '1',
          countryCode: 'US',
        ),
      );
    });

    test('getMultipleAlbums only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'albums', single: false);

      await _validateInclude(
        path: '/albums',
        client: client,
        history: history,
        invoke: () => getMultipleAlbumsImpl(
          client,
          tidalAuthToken: _token(),
          ids: ['1'],
          countryCode: 'US',
        ),
      );
    });

    test('getAlbumsByBarcodeId only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'albums', single: false);

      await _validateInclude(
        path: '/albums',
        client: client,
        history: history,
        invoke: () => getAlbumsByBarcodeIdImpl(
          client,
          tidalAuthToken: _token(),
          barcodeId: '1',
          countryCode: 'US',
        ),
      );
    });

    test('getAlbumsByArtist only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'albums', single: false);

      await _validateInclude(
        path: '/artists/{id}/relationships/albums',
        client: client,
        history: history,
        invoke: () => getAlbumsByArtistImpl(
          client,
          tidalAuthToken: _token(),
          artistId: '1',
          countryCode: 'US',
        ),
      );
    });

    test('getSingleArtist only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'artists', single: true);

      await _validateInclude(
        path: '/artists/{id}',
        client: client,
        history: history,
        invoke: () => getSingleArtistImpl(
          client,
          tidalAuthToken: _token(),
          id: '1',
          countryCode: 'US',
        ),
      );
    });

    test('getSingleTrack only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'tracks', single: true);

      await _validateInclude(
        path: '/tracks/{id}',
        client: client,
        history: history,
        invoke: () => getSingleTrackImpl(
          client,
          tidalAuthToken: _token(),
          id: '1',
          countryCode: 'US',
        ),
      );
    });

    test('getSingleVideo only requests available includes', () async {
      final history = <String>{};
      final client = _mockClient(history, type: 'videos', single: true);

      await _validateInclude(
        path: '/videos/{id}',
        client: client,
        history: history,
        invoke: () => getSingleVideoImpl(
          client,
          tidalAuthToken: _token(),
          id: '1',
          countryCode: 'US',
        ),
      );
    });
  });
}
