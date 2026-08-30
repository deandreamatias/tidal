import 'package:test/test.dart';
import 'package:tidal/src/types/shared/resource_identifier.dart';
import 'package:tidal/src/types/video/videos_multi_relationship_document.dart';

void main() {
  group('VideosMultiRelationshipDataDocument', () {
    test('Should default to empty list when data is absent', () {
      final doc = VideosMultiRelationshipDataDocument.fromJson(
        <String, dynamic>{},
      );
      expect(doc.data, isEmpty);
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = VideosMultiRelationshipDataDocument.fromJson({
        'data': [
          {'id': 'video-1', 'type': 'videos'},
        ],
        'included': [
          {
            'id': 'artist-1',
            'type': 'artists',
            'attributes': {'name': 'Artist'},
          },
        ],
        'links': {
          'links': {'self': '/artists/artist-1/videos'},
        },
      });
      expect(doc.data, hasLength(1));
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const doc = VideosMultiRelationshipDataDocument(data: []);
      expect(doc.props, [<ResourceIdentifier>[], null, null]);
    });
  });
}
