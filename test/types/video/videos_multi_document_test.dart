import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('VideosMultiResourceDataDocument', () {
    test('Should default to empty list when data is absent', () {
      final doc = VideosMultiResourceDataDocument.fromJson(<String, dynamic>{});
      expect(doc.data, isEmpty);
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = VideosMultiResourceDataDocument.fromJson({
        'data': [
          {'id': 'video-1', 'type': 'videos'},
          {'id': 'video-2', 'type': 'videos'},
        ],
        'included': [
          {
            'id': 'artist-1',
            'type': 'artists',
            'attributes': {'name': 'Artist'},
          },
        ],
        'links': {
          'links': {
            'self': '/artists/artist-1/videos',
            'next': '/artists/artist-1/videos?page[cursor]=abc',
          },
        },
      });
      expect(doc.data, hasLength(2));
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const doc = VideosMultiResourceDataDocument(data: []);
      expect(doc.props, [[], null, null]);
    });
  });
}
