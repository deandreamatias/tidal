import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('ArtistsSingleResourceDataDocument', () {
    test('Should construct from JSON with data only', () {
      final doc = ArtistsSingleResourceDataDocument.fromJson({
        'data': {'id': 'artist-1', 'type': 'artists'},
      });
      expect(doc.data.id, 'artist-1');
      expect(doc.data.type, 'artists');
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = ArtistsSingleResourceDataDocument.fromJson({
        'data': {'id': 'artist-1', 'type': 'artists'},
        'included': [
          {
            'id': 'album-1',
            'type': 'albums',
            'attributes': {'title': 'Album'},
          },
        ],
        'links': {
          'links': {
            'self': '/artists/artist-1',
            'next': '/artists/artist-1?page[cursor]=abc',
          },
        },
      });
      expect(doc.data.id, 'artist-1');
      expect(doc.included, hasLength(1));
      expect(doc.included!.first.id, 'album-1');
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const obj = ArtistsResourceObject(id: '1', type: 'artists');
      const doc = ArtistsSingleResourceDataDocument(data: obj);
      expect(doc.props, [obj, null, null]);
    });
  });
}
