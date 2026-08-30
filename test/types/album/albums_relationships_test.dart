import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('AlbumsRelationships', () {
    test('Should construct from JSON with all fields', () {
      final rels = AlbumsRelationships.fromJson({
        'artists': {
          'data': [
            {'id': '1', 'type': 'artists'},
          ],
        },
        'items': {
          'data': [
            {'id': '1', 'type': 'tracks'},
          ],
        },
        'providers': {
          'data': [
            {'id': '1', 'type': 'providers'},
          ],
        },
        'similarAlbums': {
          'data': [
            {'id': '2', 'type': 'albums'},
          ],
        },
      });
      expect(rels.artists, isNotNull);
      expect(rels.artists!.data.first.id, '1');
      expect(rels.items, isNotNull);
      expect(rels.providers, isNotNull);
      expect(rels.similarAlbums, isNotNull);
    });

    test('Should default to null for missing fields', () {
      final rels = AlbumsRelationships.fromJson(<String, dynamic>{});
      expect(rels.artists, isNull);
      expect(rels.items, isNull);
      expect(rels.providers, isNull);
      expect(rels.similarAlbums, isNull);
    });

    test('Should have correct Equatable props', () {
      const rels = AlbumsRelationships();
      expect(rels.props, [null, null, null, null]);
    });
  });
}
