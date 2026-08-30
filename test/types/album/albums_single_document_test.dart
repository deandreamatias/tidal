import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('AlbumsSingleResourceDataDocument', () {
    test('Should construct from JSON with data only', () {
      final doc = AlbumsSingleResourceDataDocument.fromJson({
        'data': {'id': 'album-1', 'type': 'albums'},
      });
      expect(doc.data.id, 'album-1');
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = AlbumsSingleResourceDataDocument.fromJson({
        'data': {'id': 'album-1', 'type': 'albums'},
        'included': [
          {
            'id': 'artist-1',
            'type': 'artists',
            'attributes': {'name': 'Artist'},
          },
        ],
        'links': {
          'links': {'self': '/albums/album-1'},
        },
      });
      expect(doc.data.id, 'album-1');
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const obj = AlbumsResourceObject(id: '1', type: 'albums');
      const doc = AlbumsSingleResourceDataDocument(data: obj);
      expect(doc.props, [obj, null, null]);
    });
  });
}
