import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('VideosResourceObject', () {
    test('Should construct from JSON with all fields', () {
      final obj = VideosResourceObject.fromJson({
        'id': 'video-1',
        'type': 'videos',
        'attributes': {
          'title': 'Test Video',
          'isrc': 'USRC17607839',
          'duration': 'PT4M30S',
          'explicit': false,
          'popularity': 0.5,
        },
        'relationships': {
          'artists': {
            'data': [
              {'id': '1', 'type': 'artists'},
            ],
          },
        },
      });
      expect(obj.id, 'video-1');
      expect(obj.type, 'videos');
      expect(obj.attributes, isNotNull);
      expect(obj.attributes!.title, 'Test Video');
      expect(obj.relationships, isNotNull);
    });

    test('Should throw when required fields are missing', () {
      expect(
        () => VideosResourceObject.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final obj = VideosResourceObject.fromJson({
        'id': 'video-1',
        'type': 'videos',
      });
      expect(obj.id, 'video-1');
      expect(obj.type, 'videos');
      expect(obj.attributes, isNull);
      expect(obj.relationships, isNull);
    });

    test('Should have correct Equatable props', () {
      const obj = VideosResourceObject(id: '1', type: 'videos');
      expect(obj.props, ['1', 'videos', null, null]);
    });
  });
}
