import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('AlbumsAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = AlbumsAttributes.fromJson({
        'title': 'Test Album',
        'barcodeId': '00854242007552',
        'numberOfVolumes': 1,
        'numberOfItems': 2,
        'duration': 'PT41M5S',
        'explicit': true,
        'releaseDate': '2024-01-15',
        'copyright': {'text': '2024 Test Label'},
        'popularity': 0.75,
        'availability': ['US', 'GB'],
        'mediaTags': ['HI_RES', 'LOSSLESS'],
        'imageLinks': [
          {
            'href': 'https://img.example.com/album.jpg',
            'meta': {'width': 1200, 'height': 1200},
          },
        ],
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'web'},
          },
        ],
        'type': 'ALBUM',
      });
      expect(attrs.title, 'Test Album');
      expect(attrs.barcodeId, '00854242007552');
      expect(attrs.numberOfVolumes, 1);
      expect(attrs.numberOfItems, 2);
      expect(attrs.duration, 'PT41M5S');
      expect(attrs.explicit, true);
      expect(attrs.releaseDate, '2024-01-15');
      expect(attrs.copyright?.text, '2024 Test Label');
      expect(attrs.popularity, 0.75);
      expect(attrs.availability, ['US', 'GB']);
      expect(attrs.mediaTags, ['HI_RES', 'LOSSLESS']);
      expect(attrs.imageLinks, hasLength(1));
      expect(attrs.imageLinks!.first.href, 'https://img.example.com/album.jpg');
      expect(attrs.externalLinks, hasLength(1));
      expect(attrs.type, 'ALBUM');
    });

    test('Should default to empty/zero for missing fields', () {
      final attrs = AlbumsAttributes.fromJson(<String, dynamic>{});
      expect(attrs.title, '');
      expect(attrs.barcodeId, '');
      expect(attrs.numberOfVolumes, 0);
      expect(attrs.numberOfItems, 0);
      expect(attrs.duration, '');
      expect(attrs.explicit, false);
      expect(attrs.releaseDate, isNull);
      expect(attrs.copyright, isNull);
      expect(attrs.popularity, 0.0);
      expect(attrs.availability, isNull);
      expect(attrs.mediaTags, isNull);
      expect(attrs.imageLinks, isNull);
      expect(attrs.externalLinks, isNull);
      expect(attrs.type, '');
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
        type: 'ALBUM',
      );
      expect(attrs.props, [
        'Title',
        'barcode',
        1,
        2,
        'PT41M5S',
        false,
        null,
        null,
        0.5,
        null,
        null,
        null,
        null,
        'ALBUM',
      ]);
    });
  });
}
