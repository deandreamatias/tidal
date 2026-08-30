import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('VideosRelationships', () {
    test('Should construct from JSON with all fields', () {
      final rels = VideosRelationships.fromJson({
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
        'providers': {
          'data': [
            {'id': '1', 'type': 'providers'},
          ],
        },
      });
      expect(rels.albums, isNotNull);
      expect(rels.artists, isNotNull);
      expect(rels.providers, isNotNull);
    });

    test('Should default to null for missing fields', () {
      final rels = VideosRelationships.fromJson(<String, dynamic>{});
      expect(rels.albums, isNull);
      expect(rels.artists, isNull);
      expect(rels.providers, isNull);
    });

    test('Should have correct Equatable props', () {
      const rels = VideosRelationships();
      expect(rels.props, List.filled(9, null));
    });
  });
}
