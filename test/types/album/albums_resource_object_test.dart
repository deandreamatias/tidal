import 'package:deep_pick/deep_pick.dart';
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
          'albumType': 'ALBUM',
          'barcodeId': '00854242007552',
          'duration': 'PT41M5S',
          'explicit': false,
          'numberOfItems': 2,
          'numberOfVolumes': 1,
          'mediaTags': ['HIRES_LOSSLESS'],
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

    test('Should throw when required fields are missing', () {
      expect(
        () => AlbumsResourceObject.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final obj = AlbumsResourceObject.fromJson({
        'id': 'album-1',
        'type': 'albums',
      });
      expect(obj.id, 'album-1');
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
