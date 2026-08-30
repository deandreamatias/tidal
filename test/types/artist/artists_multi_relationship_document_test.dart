import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('ArtistsMultiRelationshipDataDocument', () {
    test('Should default to empty list when data is absent', () {
      final doc = ArtistsMultiRelationshipDataDocument.fromJson(
        <String, dynamic>{},
      );
      expect(doc.data, isEmpty);
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = ArtistsMultiRelationshipDataDocument.fromJson({
        'data': [
          {'id': 'artist-1', 'type': 'artists'},
          {'id': 'artist-2', 'type': 'artists'},
        ],
        'included': [
          {
            'id': 'album-1',
            'type': 'albums',
            'attributes': {'title': 'Album'},
          },
        ],
        'links': {
          'links': {'self': '/artists/artist-1/similarArtists'},
        },
      });
      expect(doc.data, hasLength(2));
      expect(doc.data.first.id, 'artist-1');
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const doc = ArtistsMultiRelationshipDataDocument(data: []);
      expect(doc.props, [[], null, null]);
    });
  });
}
