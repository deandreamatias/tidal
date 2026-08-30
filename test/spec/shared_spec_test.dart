import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('Copyright', () {
    test('parses the required text', () {
      final copyright = Copyright.fromJson({'text': '(C) 2022 Label'});

      expect(copyright.text, '(C) 2022 Label');
    });
  });

  group('ExternalLink', () {
    test('parses href and the meta type enum', () {
      final link = ExternalLink.fromJson(const {
        'href': 'https://tidal.com',
        'meta': {'type': 'TWITTER'},
      });

      expect(link.href, 'https://tidal.com');
      expect(link.meta.type, ExternalLinkMetaType.TWITTER);
    });

    test('parses an unknown meta type to null', () {
      final link = ExternalLink.fromJson(const {
        'href': 'https://tidal.com',
        'meta': {'type': 'unknown'},
      });

      expect(link.meta.type, isNull);
    });
  });

  group('ResourceIdentifier', () {
    test('parses the raw meta map', () {
      final identifier = ResourceIdentifier.fromJson(const {
        'id': '1',
        'type': 'tracks',
        'meta': {
          'replacement': {'provenance': 'x'},
        },
      });

      expect(identifier.id, '1');
      expect(identifier.type, 'tracks');
      expect(identifier.meta, isNotNull);
      expect(identifier.meta, containsPair('replacement', isNotNull));
    });
  });

  group('IncludedResource', () {
    test('parses id, type and attributes', () {
      final included = IncludedResource.fromJson(const {
        'id': '15356',
        'type': 'artists',
        'attributes': {'name': 'Lupe Fiasco'},
      });

      expect(included.id, '15356');
      expect(included.type, 'artists');
      expect(included.attributes, containsPair('name', 'Lupe Fiasco'));
    });
  });
}
