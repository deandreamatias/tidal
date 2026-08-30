import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('AlbumsMultiResourceDataDocument', () {
    test('Should default to empty list when data is absent', () {
      final doc = AlbumsMultiResourceDataDocument.fromJson(<String, dynamic>{});
      expect(doc.data, isEmpty);
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = AlbumsMultiResourceDataDocument.fromJson({
        'data': [
          {'id': 'album-1', 'type': 'albums'},
          {'id': 'album-2', 'type': 'albums'},
        ],
        'included': [
          {
            'id': 'artist-1',
            'type': 'artists',
            'attributes': {'name': 'Artist'},
          },
        ],
        'links': {
          'self': '/artists/artist-1/albums',
          'next': '/artists/artist-1/albums?page[cursor]=abc',
          'meta': {'nextCursor': 'abc'},
        },
      });
      expect(doc.data, hasLength(2));
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const doc = AlbumsMultiResourceDataDocument(data: []);
      expect(doc.props, [[], null, null]);
    });
  });
}
