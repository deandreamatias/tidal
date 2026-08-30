import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

import '../helpers/spec_samples.dart';

T? _enum<T extends Enum>(List<T> values, Object? name) {
  if (name == null) return null;
  for (final value in values) {
    if (value.name == name) return value;
  }
  return null;
}

List<ExternalLink>? _externalLinks(Object? value) {
  if (value is! List) return null;
  return value
      .map((e) => ExternalLink.fromJson(e as Map<String, dynamic>))
      .toList();
}

List<Availability>? _availability(Object? value) {
  if (value is! List) return null;
  return value
      .map((e) => _enum(Availability.values, e))
      .toList()
      .whereType<Availability>()
      .toList();
}

Map<String, Object?> _albumsValues(AlbumsAttributes m) => {
  'accessType': m.accessType,
  'ai': m.ai,
  'albumType': m.albumType,
  'availability': m.availability,
  'barcodeId': m.barcodeId,
  'copyright': m.copyright,
  'createdAt': m.createdAt,
  'duration': m.duration,
  'explicit': m.explicit,
  'externalLinks': m.externalLinks,
  'mediaTags': m.mediaTags,
  'numberOfItems': m.numberOfItems,
  'numberOfVolumes': m.numberOfVolumes,
  'popularity': m.popularity,
  'releaseDate': m.releaseDate,
  'title': m.title,
  'version': m.version,
};

Map<String, Object?> _albumsExpected(Map<String, dynamic> sample) => {
  'accessType': _enum(AccessType.values, sample['accessType']),
  'ai': sample['ai'],
  'albumType': _enum(AlbumType.values, sample['albumType']),
  'availability': _availability(sample['availability']),
  'barcodeId': sample['barcodeId'],
  'copyright': sample['copyright'] == null
      ? null
      : Copyright.fromJson(sample['copyright'] as Map<String, dynamic>),
  'createdAt': sample['createdAt'],
  'duration': sample['duration'],
  'explicit': sample['explicit'],
  'externalLinks': _externalLinks(sample['externalLinks']),
  'mediaTags': sample['mediaTags'],
  'numberOfItems': sample['numberOfItems'],
  'numberOfVolumes': sample['numberOfVolumes'],
  'popularity': sample['popularity'],
  'releaseDate': sample['releaseDate'],
  'title': sample['title'],
  'version': sample['version'],
};

Map<String, Object?> _artistsValues(ArtistsAttributes m) => {
  'contributionsEnabled': m.contributionsEnabled,
  'contributionsSalesPitch': m.contributionsSalesPitch,
  'externalLinks': m.externalLinks,
  'handle': m.handle,
  'name': m.name,
  'ownerType': m.ownerType,
  'popularity': m.popularity,
  'spotlighted': m.spotlighted,
};

Map<String, Object?> _artistsExpected(Map<String, dynamic> sample) => {
  'contributionsEnabled': sample['contributionsEnabled'],
  'contributionsSalesPitch': sample['contributionsSalesPitch'],
  'externalLinks': _externalLinks(sample['externalLinks']),
  'handle': sample['handle'],
  'name': sample['name'],
  'ownerType': _enum(OwnerType.values, sample['ownerType']),
  'popularity': sample['popularity'],
  'spotlighted': sample['spotlighted'],
};

Map<String, Object?> _tracksValues(TracksAttributes m) => {
  'accessType': m.accessType,
  'ai': m.ai,
  'availability': m.availability,
  'bpm': m.bpm,
  'copyright': m.copyright,
  'createdAt': m.createdAt,
  'duration': m.duration,
  'explicit': m.explicit,
  'externalLinks': m.externalLinks,
  'isrc': m.isrc,
  'key': m.key,
  'keyScale': m.keyScale,
  'mediaTags': m.mediaTags,
  'popularity': m.popularity,
  'spotlighted': m.spotlighted,
  'title': m.title,
  'toneTags': m.toneTags,
  'version': m.version,
};

Map<String, Object?> _tracksExpected(Map<String, dynamic> sample) => {
  'accessType': _enum(AccessType.values, sample['accessType']),
  'ai': sample['ai'],
  'availability': _availability(sample['availability']),
  'bpm': sample['bpm'],
  'copyright': sample['copyright'] == null
      ? null
      : Copyright.fromJson(sample['copyright'] as Map<String, dynamic>),
  'createdAt': sample['createdAt'],
  'duration': sample['duration'],
  'explicit': sample['explicit'],
  'externalLinks': _externalLinks(sample['externalLinks']),
  'isrc': sample['isrc'],
  'key': _enum(MusicalKey.values, sample['key']),
  'keyScale': _enum(KeyScale.values, sample['keyScale']),
  'mediaTags': sample['mediaTags'],
  'popularity': sample['popularity'],
  'spotlighted': sample['spotlighted'],
  'title': sample['title'],
  'toneTags': sample['toneTags'],
  'version': sample['version'],
};

Map<String, Object?> _videosValues(VideosAttributes m) => {
  'availability': m.availability,
  'copyright': m.copyright,
  'duration': m.duration,
  'explicit': m.explicit,
  'externalLinks': m.externalLinks,
  'isrc': m.isrc,
  'popularity': m.popularity,
  'releaseDate': m.releaseDate,
  'title': m.title,
  'version': m.version,
};

Map<String, Object?> _videosExpected(Map<String, dynamic> sample) => {
  'availability': _availability(sample['availability']),
  'copyright': sample['copyright'] == null
      ? null
      : Copyright.fromJson(sample['copyright'] as Map<String, dynamic>),
  'duration': sample['duration'],
  'explicit': sample['explicit'],
  'externalLinks': _externalLinks(sample['externalLinks']),
  'isrc': sample['isrc'],
  'popularity': sample['popularity'],
  'releaseDate': sample['releaseDate'],
  'title': sample['title'],
  'version': sample['version'],
};

Map<String, Object?> _searchValues(SearchResultsAttributes m) => {
  'didYouMean': m.didYouMean,
  'query': m.query,
  'trackingId': m.trackingId,
};

void _expectParsesSchema<T>({
  required String schemaName,
  required Map<String, Object?> Function(T) values,
  required Map<String, Object?> Function(Map<String, dynamic>) expected,
  required T Function(Map<String, dynamic>) parse,
  Set<String> exclude = const {},
}) {
  final sample = sampleFromNamedSchema(schemaName);
  final parsed = parse(sample);
  final actual = values(parsed);
  final expectedKeys = sample.keys.toSet().difference(exclude);
  expect(
    actual.keys.toSet(),
    expectedKeys,
    reason: 'every property of $schemaName must be modeled',
  );
  for (final key in expectedKeys) {
    expect(actual[key], expected(sample)[key], reason: 'property: $key');
  }
}

void main() {
  group('AlbumsAttributes', () {
    test('parses every property of Albums_Attributes', () {
      _expectParsesSchema(
        schemaName: 'Albums_Attributes',
        values: _albumsValues,
        expected: _albumsExpected,
        parse: AlbumsAttributes.fromJson,
        exclude: const {'type'},
      );
    });
  });

  group('ArtistsAttributes', () {
    test('parses every property of Artists_Attributes', () {
      _expectParsesSchema(
        schemaName: 'Artists_Attributes',
        values: _artistsValues,
        expected: _artistsExpected,
        parse: ArtistsAttributes.fromJson,
      );
    });
  });

  group('TracksAttributes', () {
    test('parses every property of Tracks_Attributes', () {
      _expectParsesSchema(
        schemaName: 'Tracks_Attributes',
        values: _tracksValues,
        expected: _tracksExpected,
        parse: TracksAttributes.fromJson,
      );
    });
  });

  group('VideosAttributes', () {
    test('parses every property of Videos_Attributes', () {
      _expectParsesSchema(
        schemaName: 'Videos_Attributes',
        values: _videosValues,
        expected: _videosExpected,
        parse: VideosAttributes.fromJson,
      );
    });
  });

  group('SearchResultsAttributes', () {
    test('parses every property of SearchResults_Attributes', () {
      _expectParsesSchema(
        schemaName: 'SearchResults_Attributes',
        values: _searchValues,
        expected: (sample) => {
          'didYouMean': sample['didYouMean'],
          'query': sample['query'],
          'trackingId': sample['trackingId'],
        },
        parse: SearchResultsAttributes.fromJson,
      );
    });
  });
}
