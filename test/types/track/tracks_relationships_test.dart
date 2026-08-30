import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('TracksRelationships', () {
    test('Should construct from JSON with all fields', () {
      final rels = TracksRelationships.fromJson({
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
        'similarTracks': {
          'data': [
            {'id': '2', 'type': 'tracks'},
          ],
        },
        'providers': {
          'data': [
            {'id': '1', 'type': 'providers'},
          ],
        },
        'radio': {
          'data': [
            {'id': '1', 'type': 'radio'},
          ],
        },
      });
      expect(rels.albums, isNotNull);
      expect(rels.artists, isNotNull);
      expect(rels.similarTracks, isNotNull);
      expect(rels.providers, isNotNull);
      expect(rels.radio, isNotNull);
    });

    test('Should default to null for missing fields', () {
      final rels = TracksRelationships.fromJson(<String, dynamic>{});
      expect(rels.albums, isNull);
      expect(rels.artists, isNull);
      expect(rels.similarTracks, isNull);
      expect(rels.providers, isNull);
      expect(rels.radio, isNull);
    });

    test('Should have correct Equatable props', () {
      const rels = TracksRelationships();
      expect(rels.props, [null, null, null, null, null]);
    });
  });
}
