import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('SearchResultsRelationships', () {
    test('Should construct from JSON with all fields', () {
      final rels = SearchResultsRelationships.fromJson({
        'albums': {
          'data': [
            {'id': '1', 'type': 'albums'},
          ],
        },
        'artists': {
          'data': [
            {'id': '1', 'type': 'artists'},
          ],
        },
        'tracks': {
          'data': [
            {'id': '1', 'type': 'tracks'},
          ],
        },
        'videos': {
          'data': [
            {'id': '1', 'type': 'videos'},
          ],
        },
        'playlists': {
          'data': [
            {'id': '1', 'type': 'playlists'},
          ],
        },
        'topHits': {
          'data': [
            {'id': '1', 'type': 'tracks'},
          ],
        },
      });
      expect(rels.albums, isNotNull);
      expect(rels.artists, isNotNull);
      expect(rels.tracks, isNotNull);
      expect(rels.videos, isNotNull);
      expect(rels.playlists, isNotNull);
      expect(rels.topHits, isNotNull);
    });

    test('Should default to null for missing fields', () {
      final rels = SearchResultsRelationships.fromJson(<String, dynamic>{});
      expect(rels.albums, isNull);
      expect(rels.artists, isNull);
      expect(rels.tracks, isNull);
      expect(rels.videos, isNull);
      expect(rels.playlists, isNull);
      expect(rels.topHits, isNull);
    });

    test('Should have correct Equatable props', () {
      const rels = SearchResultsRelationships();
      expect(rels.props, [null, null, null, null, null, null]);
    });
  });
}
