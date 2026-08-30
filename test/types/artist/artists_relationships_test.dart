import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('ArtistsRelationships', () {
    test('Should construct from JSON with all fields', () {
      final rels = ArtistsRelationships.fromJson({
        'similarArtists': {
          'data': [
            {'id': '2', 'type': 'artists'},
          ],
        },
        'albums': {
          'data': [
            {'id': '1', 'type': 'albums'},
          ],
        },
        'tracks': {
          'data': [
            {'id': '3', 'type': 'tracks'},
          ],
        },
        'videos': {
          'data': [
            {'id': '4', 'type': 'videos'},
          ],
        },
        'trackProviders': {
          'data': [
            {'id': '5', 'type': 'providers'},
          ],
        },
        'radio': {
          'data': [
            {'id': '6', 'type': 'radio'},
          ],
        },
      });
      expect(rels.similarArtists, isNotNull);
      expect(rels.similarArtists!.data, hasLength(1));
      expect(rels.albums, isNotNull);
      expect(rels.albums!.data.first.id, '1');
      expect(rels.tracks, isNotNull);
      expect(rels.videos, isNotNull);
      expect(rels.trackProviders, isNotNull);
      expect(rels.radio, isNotNull);
    });

    test('Should default to null for missing fields', () {
      final rels = ArtistsRelationships.fromJson(<String, dynamic>{});
      expect(rels.similarArtists, isNull);
      expect(rels.albums, isNull);
      expect(rels.tracks, isNull);
      expect(rels.videos, isNull);
      expect(rels.trackProviders, isNull);
      expect(rels.radio, isNull);
    });

    test('Should have correct Equatable props', () {
      const rels = ArtistsRelationships();
      expect(rels.props, [null, null, null, null, null, null]);
    });
  });
}
