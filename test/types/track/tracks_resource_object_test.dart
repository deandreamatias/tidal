import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('TracksResourceObject', () {
    test('Should construct from JSON with all fields', () {
      final obj = TracksResourceObject.fromJson({
        'id': 'track-1',
        'type': 'tracks',
        'attributes': {
          'title': 'Test Track',
          'isrc': 'USRC17607839',
          'duration': 'PT3M45S',
          'explicit': false,
          'popularity': 0.5,
          'key': 'C',
          'keyScale': 'MAJOR',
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
      expect(obj.id, 'track-1');
      expect(obj.type, 'tracks');
      expect(obj.attributes, isNotNull);
      expect(obj.attributes!.title, 'Test Track');
      expect(obj.relationships, isNotNull);
    });

    test('Should throw when required fields are missing', () {
      expect(
        () => TracksResourceObject.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final obj = TracksResourceObject.fromJson({
        'id': 'track-1',
        'type': 'tracks',
      });
      expect(obj.id, 'track-1');
      expect(obj.type, 'tracks');
      expect(obj.attributes, isNull);
      expect(obj.relationships, isNull);
    });

    test('Should have correct Equatable props', () {
      const obj = TracksResourceObject(id: '1', type: 'tracks');
      expect(obj.props, ['1', 'tracks', null, null]);
    });
  });
}
