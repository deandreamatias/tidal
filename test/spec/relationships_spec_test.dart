import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

import '../helpers/spec_samples.dart';

/// Asserts that a relationships class exposes every relationship of its schema
/// and parses it consistently with the schema definition.
void _expectParsesRelationships({
  required String schemaName,
  required Set<String> toOne,
  required Map<String, Object?> Function(dynamic relationships) values,
  required dynamic Function(Map<String, dynamic>) parse,
}) {
  void testPresent() {
    final sample = sampleFromNamedSchema(schemaName);
    final parsed = parse(sample);
    final actual = values(parsed);
    expect(
      actual.keys.toSet(),
      sample.keys.toSet(),
      reason: 'every relationship of $schemaName must be modeled',
    );
    for (final key in sample.keys) {
      final raw = sample[key] as Map<String, dynamic>;
      final expected = toOne.contains(key)
          ? (raw['data'] == null
                ? null
                : ResourceIdentifier.fromJson(
                    raw['data'] as Map<String, dynamic>,
                  ))
          : RelationshipData.fromJson(raw).data;
      expect(actual[key], expected, reason: 'relationship: $key');
    }
  }

  void testToOneNull() {
    final json = <String, dynamic>{
      for (final key in toOne) key: {'data': null},
    };
    final parsed = parse(json);
    final actual = values(parsed);
    for (final key in toOne) {
      expect(actual[key], isNull, reason: 'to-one $key must be null');
    }
  }

  test('parses every relationship from $schemaName', testPresent);
  test('to-one relationships are null when data is null', testToOneNull);
}

void main() {
  group('AlbumsRelationships', () {
    _expectParsesRelationships(
      schemaName: 'Albums_Relationships',
      toOne: {'albumStatistics', 'priceConfig', 'replacement', 'usageRules'},
      values: (r) => {
        'albumStatistics': (r as AlbumsRelationships).albumStatistics,
        'artists': r.artists?.data,
        'coverArt': r.coverArt?.data,
        'genres': r.genres?.data,
        'items': r.items?.data,
        'owners': r.owners?.data,
        'priceConfig': r.priceConfig,
        'providers': r.providers?.data,
        'replacement': r.replacement,
        'shares': r.shares?.data,
        'similarAlbums': r.similarAlbums?.data,
        'suggestedCoverArts': r.suggestedCoverArts?.data,
        'usageRules': r.usageRules,
      },
      parse: AlbumsRelationships.fromJson,
    );
  });

  group('ArtistsRelationships', () {
    _expectParsesRelationships(
      schemaName: 'Artists_Relationships',
      toOne: {'biography', 'claimStatus'},
      values: (r) => {
        'albums': (r as ArtistsRelationships).albums?.data,
        'biography': r.biography,
        'claimStatus': r.claimStatus,
        'followers': r.followers?.data,
        'following': r.following?.data,
        'owners': r.owners?.data,
        'profileArt': r.profileArt?.data,
        'radio': r.radio?.data,
        'roles': r.roles?.data,
        'similarArtists': r.similarArtists?.data,
        'trackProviders': r.trackProviders?.data,
        'tracks': r.tracks?.data,
        'videos': r.videos?.data,
      },
      parse: ArtistsRelationships.fromJson,
    );
  });

  group('TracksRelationships', () {
    _expectParsesRelationships(
      schemaName: 'Tracks_Relationships',
      toOne: {
        'download',
        'metadataStatus',
        'priceConfig',
        'replacement',
        'sourceFile',
        'trackStatistics',
        'usageRules',
      },
      values: (r) => {
        'albums': (r as TracksRelationships).albums?.data,
        'artists': r.artists?.data,
        'credits': r.credits?.data,
        'download': r.download,
        'genres': r.genres?.data,
        'lyrics': r.lyrics?.data,
        'metadataStatus': r.metadataStatus,
        'owners': r.owners?.data,
        'priceConfig': r.priceConfig,
        'providers': r.providers?.data,
        'radio': r.radio?.data,
        'replacement': r.replacement,
        'shares': r.shares?.data,
        'similarTracks': r.similarTracks?.data,
        'sourceFile': r.sourceFile,
        'suggestedTracks': r.suggestedTracks?.data,
        'trackStatistics': r.trackStatistics,
        'usageRules': r.usageRules,
      },
      parse: TracksRelationships.fromJson,
    );
  });

  group('VideosRelationships', () {
    _expectParsesRelationships(
      schemaName: 'Videos_Relationships',
      toOne: {'replacement', 'usageRules'},
      values: (r) => {
        'albums': (r as VideosRelationships).albums?.data,
        'artists': r.artists?.data,
        'credits': r.credits?.data,
        'providers': r.providers?.data,
        'replacement': r.replacement,
        'similarVideos': r.similarVideos?.data,
        'suggestedVideos': r.suggestedVideos?.data,
        'thumbnailArt': r.thumbnailArt?.data,
        'usageRules': r.usageRules,
      },
      parse: VideosRelationships.fromJson,
    );
  });

  group('SearchResultsRelationships', () {
    _expectParsesRelationships(
      schemaName: 'SearchResults_Relationships',
      toOne: {},
      values: (r) => {
        'albums': (r as SearchResultsRelationships).albums?.data,
        'artists': r.artists?.data,
        'playlists': r.playlists?.data,
        'topHits': r.topHits?.data,
        'tracks': r.tracks?.data,
        'videos': r.videos?.data,
      },
      parse: SearchResultsRelationships.fromJson,
    );
  });
}
