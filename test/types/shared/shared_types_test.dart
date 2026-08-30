import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('Shared types fromJson', () {
    group('ExternalLinkMeta', () {
      test('Should parse from valid JSON', () {
        final meta = ExternalLinkMeta.fromJson({'type': 'TWITTER'});
        expect(meta.type, ExternalLinkMetaType.TWITTER);
      });

      test('Should be null for unknown or missing type', () {
        final meta = ExternalLinkMeta.fromJson({'type': 'unknown'});
        expect(meta.type, isNull);
      });

      test('Should have correct Equatable props', () {
        const meta = ExternalLinkMeta(type: ExternalLinkMetaType.TWITTER);
        expect(meta.props, [ExternalLinkMetaType.TWITTER]);
      });
    });

    group('ExternalLink', () {
      test('Should parse from valid JSON', () {
        final link = ExternalLink.fromJson({
          'href': 'https://example.com',
          'meta': {'type': 'TWITTER'},
        });
        expect(link.href, 'https://example.com');
        expect(link.meta.type, ExternalLinkMetaType.TWITTER);
      });

      test('Should default when meta is absent', () {
        final link = ExternalLink.fromJson({'href': 'https://example.com'});
        expect(link.href, 'https://example.com');
        expect(link.meta.type, isNull);
      });

      test('Should default when all fields missing', () {
        final link = ExternalLink.fromJson({});
        expect(link.href, '');
        expect(link.meta.type, isNull);
      });

      test('Should have correct Equatable props', () {
        const link = ExternalLink(
          href: 'https://example.com',
          meta: ExternalLinkMeta(type: ExternalLinkMetaType.TWITTER),
        );
        expect(link.props, ['https://example.com', link.meta]);
      });
    });

    group('ImageLinkMeta', () {
      test('Should parse from valid JSON', () {
        final meta = ImageLinkMeta.fromJson({'width': 640, 'height': 480});
        expect(meta.width, 640);
        expect(meta.height, 480);
      });

      test('Should default to 0 for missing dimensions', () {
        final meta = ImageLinkMeta.fromJson({});
        expect(meta.width, 0);
        expect(meta.height, 0);
      });

      test('Should have correct Equatable props', () {
        const meta = ImageLinkMeta(width: 100, height: 200);
        expect(meta.props, [100, 200]);
      });
    });

    group('ImageLink', () {
      test('Should parse from valid JSON', () {
        final link = ImageLink.fromJson({
          'href': 'https://cdn.example.com/img.jpg',
          'meta': {'width': 1200, 'height': 800},
        });
        expect(link.href, 'https://cdn.example.com/img.jpg');
        expect(link.meta.width, 1200);
        expect(link.meta.height, 800);
      });

      test('Should default when meta is absent', () {
        final link = ImageLink.fromJson({
          'href': 'https://cdn.example.com/img.jpg',
        });
        expect(link.href, 'https://cdn.example.com/img.jpg');
        expect(link.meta.width, 0);
        expect(link.meta.height, 0);
      });

      test('Should have correct Equatable props', () {
        const link = ImageLink(
          href: 'https://cdn.example.com/img.jpg',
          meta: ImageLinkMeta(width: 640, height: 480),
        );
        expect(link.props, ['https://cdn.example.com/img.jpg', link.meta]);
      });
    });

    group('ResourceIdentifier', () {
      test('Should parse from valid JSON', () {
        final id = ResourceIdentifier.fromJson({
          'id': '123',
          'type': 'artists',
          'meta': {'role': 'main'},
        });
        expect(id.id, '123');
        expect(id.type, 'artists');
        expect(id.meta, {'role': 'main'});
      });

      test('Should default to empty strings and null meta', () {
        final id = ResourceIdentifier.fromJson({});
        expect(id.id, '');
        expect(id.type, '');
        expect(id.meta, isNull);
      });

      test('Should have correct Equatable props', () {
        const id = ResourceIdentifier(
          id: '123',
          type: 'artists',
          meta: {'role': 'main'},
        );
        expect(id.props, [
          '123',
          'artists',
          {'role': 'main'},
        ]);
      });
    });

    group('RelationshipData', () {
      test('Should parse list of resource identifiers', () {
        final data = RelationshipData.fromJson({
          'data': [
            {'id': '1', 'type': 'artists'},
            {'id': '2', 'type': 'artists'},
          ],
        });
        expect(data.data, hasLength(2));
        expect(data.data[0].id, '1');
        expect(data.data[1].id, '2');
      });

      test('Should default to empty list when data is absent', () {
        final data = RelationshipData.fromJson({});
        expect(data.data, isEmpty);
      });

      test('Should have correct Equatable props', () {
        const data = RelationshipData(data: []);
        expect(data.props, [[]]);
      });
    });

    group('IncludedResource', () {
      test('Should parse from valid JSON', () {
        final resource = IncludedResource.fromJson({
          'id': '42',
          'type': 'albums',
          'attributes': {'title': 'Test Album'},
        });
        expect(resource.id, '42');
        expect(resource.type, 'albums');
        expect(resource.attributes['title'], 'Test Album');
      });

      test('Should default when fields are missing', () {
        final resource = IncludedResource.fromJson({});
        expect(resource.id, '');
        expect(resource.type, '');
        expect(resource.attributes, isEmpty);
      });

      test('Should have correct Equatable props', () {
        const resource = IncludedResource(
          id: '42',
          type: 'albums',
          attributes: {'title': 'Test'},
        );
        expect(resource.props, [
          '42',
          'albums',
          {'title': 'Test'},
        ]);
      });
    });
  });
}
