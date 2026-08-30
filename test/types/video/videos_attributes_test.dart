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
        'availability': ['US'],
        'imageLinks': [
          {
            'href': 'https://img.example.com/video.jpg',
            'meta': {'width': 1920, 'height': 1080},
          },
        ],
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'web'},
          },
        ],
      });
      expect(attrs.title, 'Test Video');
      expect(attrs.version, 'Official Video');
      expect(attrs.isrc, 'USRC17607839');
      expect(attrs.duration, 'PT4M30S');
      expect(attrs.copyright?.text, '2024 Test Label');
      expect(attrs.releaseDate, '2024-01-15');
      expect(attrs.explicit, true);
      expect(attrs.popularity, 0.6);
      expect(attrs.availability, ['US']);
      expect(attrs.imageLinks, hasLength(1));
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
      expect(attrs.explicit, false);
      expect(attrs.popularity, 0.0);
      expect(attrs.availability, isNull);
      expect(attrs.imageLinks, isNull);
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
        'Title',
        null,
        'isrc',
        'PT4M',
        null,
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
