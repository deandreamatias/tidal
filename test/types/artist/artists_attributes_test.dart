import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('ArtistsAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = ArtistsAttributes.fromJson({
        'name': 'Test Artist',
        'popularity': 0.85,
        'contributionsEnabled': true,
        'contributionsSalesPitch': 'Help me be a full time artist',
        'handle': 'testartist',
        'ownerType': 'LABEL',
        'spotlighted': true,
        'externalLinks': [
          {
            'href': 'https://example.com',
            'meta': {'type': 'TWITTER'},
          },
        ],
      });
      expect(attrs.name, 'Test Artist');
      expect(attrs.popularity, 0.85);
      expect(attrs.contributionsEnabled, isTrue);
      expect(attrs.contributionsSalesPitch, 'Help me be a full time artist');
      expect(attrs.handle, 'testartist');
      expect(attrs.ownerType, OwnerType.LABEL);
      expect(attrs.spotlighted, isTrue);
      expect(attrs.externalLinks, hasLength(1));
      expect(attrs.externalLinks!.first.href, 'https://example.com');
    });

    test('Should default to empty/zero for missing fields', () {
      final attrs = ArtistsAttributes.fromJson(<String, dynamic>{});
      expect(attrs.name, '');
      expect(attrs.popularity, 0.0);
      expect(attrs.contributionsEnabled, isNull);
      expect(attrs.contributionsSalesPitch, isNull);
      expect(attrs.handle, isNull);
      expect(attrs.ownerType, isNull);
      expect(attrs.spotlighted, isNull);
      expect(attrs.externalLinks, isNull);
    });

    test('Should have correct Equatable props', () {
      const attrs = ArtistsAttributes(name: 'Name', popularity: 0.5);
      expect(attrs.props, [null, null, null, null, 'Name', null, 0.5, null]);
    });
  });
}
