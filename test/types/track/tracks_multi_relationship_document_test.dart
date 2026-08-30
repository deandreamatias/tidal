import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('TracksMultiRelationshipDataDocument', () {
    test('Should default to empty list when data is absent', () {
      final doc = TracksMultiRelationshipDataDocument.fromJson(
        <String, dynamic>{},
      );
      expect(doc.data, isEmpty);
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = TracksMultiRelationshipDataDocument.fromJson({
        'data': [
          {'id': 'track-1', 'type': 'tracks'},
        ],
        'included': [
          {
            'id': 'album-1',
            'type': 'albums',
            'attributes': {'title': 'Album'},
          },
        ],
        'links': {
          'links': {'self': '/albums/album-1/items'},
        },
      });
      expect(doc.data, hasLength(1));
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const doc = TracksMultiRelationshipDataDocument(data: []);
      expect(doc.props, [[], null, null]);
    });
  });
}
