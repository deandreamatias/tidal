import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('TracksSingleResourceDataDocument', () {
    test('Should construct from JSON with data only', () {
      final doc = TracksSingleResourceDataDocument.fromJson({
        'data': {'id': 'track-1', 'type': 'tracks'},
      });
      expect(doc.data.id, 'track-1');
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = TracksSingleResourceDataDocument.fromJson({
        'data': {'id': 'track-1', 'type': 'tracks'},
        'included': [
          {
            'id': 'album-1',
            'type': 'albums',
            'attributes': {'title': 'Album'},
          },
        ],
        'links': {
          'links': {'self': '/tracks/track-1'},
        },
      });
      expect(doc.data.id, 'track-1');
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const obj = TracksResourceObject(id: '1', type: 'tracks');
      const doc = TracksSingleResourceDataDocument(data: obj);
      expect(doc.props, [obj, null, null]);
    });
  });
}
