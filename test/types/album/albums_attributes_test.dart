import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('AlbumsAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = AlbumsAttributes.fromJson({
        'accessType': 'PRIVATE',
        'ai': false,
        'albumType': 'ALBUM',
        'availability': ['STREAM'],
        'title': 'Test Album',
        'barcodeId': '00854242007552',
        'numberOfVolumes': 1,
        'numberOfItems': 2,
        'duration': 'PT41M5S',
        'explicit': true,
        'releaseDate': '2024-01-15',
        'createdAt': '2024-01-15T00:00:00Z',
        'version': 'Deluxe',
        'copyright': {'text': '2024 Test Label'},
        'popularity': 0.75,
        'mediaTags': ['HIRES_LOSSLESS'],
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'TWITTER'},
          },
        ],
      });
      expect(attrs.accessType, AccessType.PRIVATE);
      expect(attrs.ai, isFalse);
      expect(attrs.albumType, AlbumType.ALBUM);
      expect(attrs.availability, [Availability.STREAM]);
      expect(attrs.title, 'Test Album');
      expect(attrs.barcodeId, '00854242007552');
      expect(attrs.numberOfVolumes, 1);
      expect(attrs.numberOfItems, 2);
      expect(attrs.duration, 'PT41M5S');
      expect(attrs.explicit, isTrue);
      expect(attrs.releaseDate, '2024-01-15');
      expect(attrs.createdAt, '2024-01-15T00:00:00Z');
      expect(attrs.version, 'Deluxe');
      expect(attrs.copyright?.text, '2024 Test Label');
      expect(attrs.popularity, 0.75);
      expect(attrs.mediaTags, ['HIRES_LOSSLESS']);
      expect(attrs.externalLinks, hasLength(1));
      expect(attrs.externalLinks!.first.href, 'https://example.com');
    });

    test('Should throw when required fields are missing', () {
      expect(
        () => AlbumsAttributes.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final attrs = AlbumsAttributes.fromJson({
        'albumType': 'ALBUM',
        'barcodeId': '00854242007552',
        'duration': 'PT41M5S',
        'explicit': true,
        'numberOfItems': 2,
        'numberOfVolumes': 1,
        'popularity': 0.5,
        'title': 'Test Album',
        'mediaTags': ['HIRES_LOSSLESS'],
      });
      expect(attrs.accessType, isNull);
      expect(attrs.ai, isNull);
      expect(attrs.albumType, AlbumType.ALBUM);
      expect(attrs.availability, isNull);
      expect(attrs.title, 'Test Album');
      expect(attrs.barcodeId, '00854242007552');
      expect(attrs.numberOfVolumes, 1);
      expect(attrs.numberOfItems, 2);
      expect(attrs.explicit, isTrue);
      expect(attrs.releaseDate, isNull);
      expect(attrs.createdAt, isNull);
      expect(attrs.version, isNull);
      expect(attrs.copyright, isNull);
      expect(attrs.popularity, 0.5);
      expect(attrs.mediaTags, ['HIRES_LOSSLESS']);
      expect(attrs.externalLinks, isNull);
    });

    test('Should have correct Equatable props', () {
      const attrs = AlbumsAttributes(
        title: 'Title',
        barcodeId: 'barcode',
        numberOfVolumes: 1,
        numberOfItems: 2,
        duration: 'PT41M5S',
        explicit: false,
        popularity: 0.5,
      );
      expect(attrs.props, [
        null,
        null,
        null,
        null,
        'barcode',
        null,
        null,
        'PT41M5S',
        false,
        null,
        null,
        2,
        1,
        0.5,
        null,
        'Title',
        null,
      ]);
    });
  });
}
