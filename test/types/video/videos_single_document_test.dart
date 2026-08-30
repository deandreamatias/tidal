import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('VideosSingleResourceDataDocument', () {
    test('Should construct from JSON with data only', () {
      final doc = VideosSingleResourceDataDocument.fromJson({
        'data': {'id': 'video-1', 'type': 'videos'},
      });
      expect(doc.data.id, 'video-1');
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = VideosSingleResourceDataDocument.fromJson({
        'data': {'id': 'video-1', 'type': 'videos'},
        'included': [
          {
            'id': 'artist-1',
            'type': 'artists',
            'attributes': {'name': 'Artist'},
          },
        ],
        'links': {
          'links': {'self': '/videos/video-1'},
        },
      });
      expect(doc.data.id, 'video-1');
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const obj = VideosResourceObject(id: '1', type: 'videos');
      const doc = VideosSingleResourceDataDocument(data: obj);
      expect(doc.props, [obj, null, null]);
    });
  });
}
