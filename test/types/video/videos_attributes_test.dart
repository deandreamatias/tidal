import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('VideosAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = VideosAttributes.fromJson({
        'title': 'Test Video',
        'version': 'Official Video',
        'isrc': 'USRC17607839',
        'duration': 'PT4M30S',
        'copyright': {'text': '2024 Test Label'},
        'releaseDate': '2024-01-15',
        'explicit': true,
        'popularity': 0.6,
        'availability': ['STREAM'],
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'TWITTER'},
          },
        ],
      });
      expect(attrs.title, 'Test Video');
      expect(attrs.version, 'Official Video');
      expect(attrs.isrc, 'USRC17607839');
      expect(attrs.duration, 'PT4M30S');
      expect(attrs.copyright?.text, '2024 Test Label');
      expect(attrs.releaseDate, '2024-01-15');
      expect(attrs.explicit, isTrue);
      expect(attrs.popularity, 0.6);
      expect(attrs.availability, [Availability.STREAM]);
      expect(attrs.externalLinks, hasLength(1));
    });

    test('Should default to empty/zero for missing fields', () {
      final attrs = VideosAttributes.fromJson(<String, dynamic>{});
      expect(attrs.title, '');
      expect(attrs.version, isNull);
      expect(attrs.isrc, '');
      expect(attrs.duration, '');
      expect(attrs.copyright, isNull);
      expect(attrs.releaseDate, isNull);
      expect(attrs.explicit, isFalse);
      expect(attrs.popularity, 0.0);
      expect(attrs.availability, isNull);
      expect(attrs.externalLinks, isNull);
    });

    test('Should have correct Equatable props', () {
      const attrs = VideosAttributes(
        title: 'Title',
        isrc: 'isrc',
        duration: 'PT4M',
        explicit: false,
        popularity: 0.5,
      );
      expect(attrs.props, [
        null,
        null,
        'PT4M',
        false,
        null,
        'isrc',
        0.5,
        null,
        'Title',
        null,
      ]);
    });
  });
}
