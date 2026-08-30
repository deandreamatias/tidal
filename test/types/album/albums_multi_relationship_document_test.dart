import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('AlbumsMultiRelationshipDataDocument', () {
    test('Should default to empty list when data is absent', () {
      final doc = AlbumsMultiRelationshipDataDocument.fromJson(
        <String, dynamic>{},
      );
      expect(doc.data, isEmpty);
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = AlbumsMultiRelationshipDataDocument.fromJson({
        'data': [
          {'id': 'album-1', 'type': 'albums'},
        ],
        'included': [
          {
            'id': 'artist-1',
            'type': 'artists',
            'attributes': {'name': 'Artist'},
          },
        ],
        'links': {
          'links': {'self': '/artists/artist-1/albums'},
        },
      });
      expect(doc.data, hasLength(1));
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const doc = AlbumsMultiRelationshipDataDocument(data: []);
      expect(doc.props, [[], null, null]);
    });
  });
}
