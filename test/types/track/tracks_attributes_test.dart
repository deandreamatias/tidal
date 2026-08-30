import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('TracksAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = TracksAttributes.fromJson({
        'title': 'Test Track',
        'version': 'Radio Edit',
        'isrc': 'USRC17607839',
        'duration': 'PT3M45S',
        'copyright': {'text': '2024 Test Label'},
        'explicit': true,
        'popularity': 0.9,
        'availability': ['US', 'GB'],
        'mediaTags': ['hi-res-lossless', 'dolby_atmos'],
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'web'},
          },
        ],
      });
      expect(attrs.title, 'Test Track');
      expect(attrs.version, 'Radio Edit');
      expect(attrs.isrc, 'USRC17607839');
      expect(attrs.duration, 'PT3M45S');
      expect(attrs.copyright?.text, '2024 Test Label');
      expect(attrs.explicit, true);
      expect(attrs.popularity, 0.9);
      expect(attrs.availability, ['US', 'GB']);
      expect(attrs.mediaTags, ['hi-res-lossless', 'dolby_atmos']);
      expect(attrs.externalLinks, hasLength(1));
    });

    test('Should default to empty/zero for missing fields', () {
      final attrs = TracksAttributes.fromJson(<String, dynamic>{});
      expect(attrs.title, '');
      expect(attrs.version, isNull);
      expect(attrs.isrc, '');
      expect(attrs.duration, '');
      expect(attrs.copyright, isNull);
      expect(attrs.explicit, false);
      expect(attrs.popularity, 0.0);
      expect(attrs.availability, isNull);
      expect(attrs.mediaTags, isNull);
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
        'Title',
        null,
        'isrc',
        'PT3M',
        null,
        false,
        0.5,
        null,
        null,
        null,
      ]);
    });
  });
}
