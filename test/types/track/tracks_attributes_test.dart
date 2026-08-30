import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('TracksAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = TracksAttributes.fromJson({
        'accessType': 'PUBLIC',
        'ai': false,
        'availability': ['STREAM', 'DJ'],
        'bpm': 122.5,
        'title': 'Test Track',
        'version': 'Radio Edit',
        'isrc': 'USRC17607839',
        'duration': 'PT3M45S',
        'createdAt': '2024-01-15T00:00:00Z',
        'key': 'C',
        'keyScale': 'MAJOR',
        'spotlighted': true,
        'toneTags': ['Happy'],
        'copyright': {'text': '2024 Test Label'},
        'explicit': true,
        'popularity': 0.9,
        'mediaTags': ['HIRES_LOSSLESS'],
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'TWITTER'},
          },
        ],
      });
      expect(attrs.accessType, AccessType.PUBLIC);
      expect(attrs.ai, isFalse);
      expect(attrs.availability, [Availability.STREAM, Availability.DJ]);
      expect(attrs.bpm, 122.5);
      expect(attrs.title, 'Test Track');
      expect(attrs.version, 'Radio Edit');
      expect(attrs.isrc, 'USRC17607839');
      expect(attrs.duration, 'PT3M45S');
      expect(attrs.createdAt, '2024-01-15T00:00:00Z');
      expect(attrs.key, MusicalKey.C);
      expect(attrs.keyScale, KeyScale.MAJOR);
      expect(attrs.spotlighted, isTrue);
      expect(attrs.toneTags, ['Happy']);
      expect(attrs.copyright?.text, '2024 Test Label');
      expect(attrs.explicit, isTrue);
      expect(attrs.popularity, 0.9);
      expect(attrs.mediaTags, ['HIRES_LOSSLESS']);
      expect(attrs.externalLinks, hasLength(1));
    });

    test('Should throw when required fields are missing', () {
      expect(
        () => TracksAttributes.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final attrs = TracksAttributes.fromJson({
        'title': 'Test Track',
        'isrc': 'USRC17607839',
        'duration': 'PT3M45S',
        'key': 'C',
        'keyScale': 'MAJOR',
        'explicit': true,
        'popularity': 0.9,
        'mediaTags': ['HIRES_LOSSLESS'],
      });
      expect(attrs.accessType, isNull);
      expect(attrs.ai, isNull);
      expect(attrs.availability, isNull);
      expect(attrs.bpm, isNull);
      expect(attrs.title, 'Test Track');
      expect(attrs.version, isNull);
      expect(attrs.isrc, 'USRC17607839');
      expect(attrs.duration, 'PT3M45S');
      expect(attrs.createdAt, isNull);
      expect(attrs.key, MusicalKey.C);
      expect(attrs.keyScale, KeyScale.MAJOR);
      expect(attrs.spotlighted, isNull);
      expect(attrs.toneTags, isNull);
      expect(attrs.copyright, isNull);
      expect(attrs.explicit, isTrue);
      expect(attrs.popularity, 0.9);
      expect(attrs.mediaTags, ['HIRES_LOSSLESS']);
      expect(attrs.externalLinks, isNull);
    });

    test('Should have correct Equatable props', () {
      const attrs = TracksAttributes(
        title: 'Title',
        isrc: 'isrc',
        duration: 'PT3M',
        explicit: false,
        popularity: 0.5,
      );
      expect(attrs.props, [
        null,
        null,
        null,
        null,
        null,
        null,
        'PT3M',
        false,
        null,
        'isrc',
        null,
        null,
        null,
        0.5,
        null,
        'Title',
        null,
        null,
      ]);
    });
  });
}
