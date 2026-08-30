import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('ArtistsResourceObject', () {
    test('Should construct from JSON with all fields', () {
      final obj = ArtistsResourceObject.fromJson({
        'id': 'artist-1',
        'type': 'artists',
        'attributes': {'name': 'Test Artist', 'popularity': 0.5},
        'relationships': {
          'similarArtists': {
            'data': [
              {'id': '2', 'type': 'artists'},
            ],
          },
        },
      });
      expect(obj.id, 'artist-1');
      expect(obj.type, 'artists');
      expect(obj.attributes, isNotNull);
      expect(obj.attributes!.name, 'Test Artist');
      expect(obj.relationships, isNotNull);
    });

    test('Should throw when required fields are missing', () {
      expect(
        () => ArtistsResourceObject.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final obj = ArtistsResourceObject.fromJson({
        'id': 'artist-1',
        'type': 'artists',
      });
      expect(obj.id, 'artist-1');
      expect(obj.type, 'artists');
      expect(obj.attributes, isNull);
      expect(obj.relationships, isNull);
    });

    test('Should have correct Equatable props', () {
      const obj = ArtistsResourceObject(id: '1', type: 'artists');
      expect(obj.props, ['1', 'artists', null, null]);
    });
  });
}
