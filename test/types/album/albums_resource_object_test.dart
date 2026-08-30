import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('AlbumsResourceObject', () {
    test('Should construct from JSON with all fields', () {
      final obj = AlbumsResourceObject.fromJson({
        'id': 'album-1',
        'type': 'albums',
        'attributes': {
          'title': 'Test Album',
          'popularity': 0.75,
          'type': 'ALBUM',
        },
        'relationships': {
          'artists': {
            'data': [
              {'id': '1', 'type': 'artists'},
            ],
          },
        },
      });
      expect(obj.id, 'album-1');
      expect(obj.type, 'albums');
      expect(obj.attributes, isNotNull);
      expect(obj.attributes!.title, 'Test Album');
      expect(obj.relationships, isNotNull);
    });

    test('Should default to empty for missing fields', () {
      final obj = AlbumsResourceObject.fromJson(<String, dynamic>{});
      expect(obj.id, '');
      expect(obj.type, 'albums');
      expect(obj.attributes, isNull);
      expect(obj.relationships, isNull);
    });

    test('Should have correct Equatable props', () {
      const obj = AlbumsResourceObject(id: '1', type: 'albums');
      expect(obj.props, ['1', 'albums', null, null]);
    });
  });
}
