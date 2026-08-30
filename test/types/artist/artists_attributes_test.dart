import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('ArtistRole', () {
    test('Should construct from JSON with all fields', () {
      final role = ArtistRole.fromJson({'id': 'role-1', 'name': 'performer'});
      expect(role.id, 'role-1');
      expect(role.name, 'performer');
    });

    test('Should default to empty string for missing fields', () {
      final role = ArtistRole.fromJson(<String, dynamic>{});
      expect(role.id, '');
      expect(role.name, '');
    });

    test('Should have correct Equatable props', () {
      const role = ArtistRole(id: 'r1', name: 'composer');
      expect(role.props, ['r1', 'composer']);
    });
  });

  group('ArtistsAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = ArtistsAttributes.fromJson({
        'name': 'Test Artist',
        'popularity': 0.85,
        'imageLinks': [
          {
            'href': 'https://img.example.com/1.jpg',
            'meta': {'width': 640, 'height': 480},
          },
        ],
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'web'},
          },
        ],
        'roles': [
          {'id': 'role-1', 'name': 'performer'},
        ],
      });
      expect(attrs.name, 'Test Artist');
      expect(attrs.popularity, 0.85);
      expect(attrs.imageLinks, hasLength(1));
      expect(attrs.imageLinks!.first.href, 'https://img.example.com/1.jpg');
      expect(attrs.externalLinks, hasLength(1));
      expect(attrs.externalLinks!.first.href, 'https://example.com');
      expect(attrs.roles, hasLength(1));
      expect(attrs.roles!.first.id, 'role-1');
      expect(attrs.roles!.first.name, 'performer');
    });

    test('Should default to empty/zero for missing fields', () {
      final attrs = ArtistsAttributes.fromJson(<String, dynamic>{});
      expect(attrs.name, '');
      expect(attrs.popularity, 0.0);
      expect(attrs.imageLinks, isNull);
      expect(attrs.externalLinks, isNull);
      expect(attrs.roles, isNull);
    });

    test('Should have correct Equatable props', () {
      const attrs = ArtistsAttributes(name: 'Name', popularity: 0.5);
      expect(attrs.props, ['Name', 0.5, null, null, null]);
    });
  });
}
