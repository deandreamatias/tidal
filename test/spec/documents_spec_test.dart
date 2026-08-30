import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

import '../helpers/spec_samples.dart';

void main() {
  group('AlbumsSingleResourceDataDocument', () {
    final sample = sampleFromNamedSchema(
      'Albums_Single_Resource_Data_Document',
    );
    final parsed = AlbumsSingleResourceDataDocument.fromJson(sample);

    test('parses data, included and links', () {
      final data = sample['data'] as Map<String, dynamic>;
      expect(parsed.data.id, data['id']);
      expect(parsed.data.type, data['type']);
      expect(parsed.data.relationships, isNotNull);
      final included = sample['included'] as List<dynamic>;
      expect(parsed.included?.length, included.length);
      final links = sample['links'] as Map<String, dynamic>;
      expect(parsed.links?.selfUrl, links['self']);
    });
  });

  group('AlbumsMultiResourceDataDocument', () {
    final sample = sampleFromNamedSchema('Albums_Multi_Resource_Data_Document');
    final parsed = AlbumsMultiResourceDataDocument.fromJson(sample);

    test('parses a list of data and links', () {
      expect(parsed.data.length, (sample['data'] as List<dynamic>).length);
      expect(parsed.data.first, isA<AlbumsResourceObject>());
    });
  });

  group('AlbumsMultiRelationshipDataDocument', () {
    final sample = sampleFromNamedSchema(
      'Albums_Multi_Relationship_Data_Document',
    );
    final parsed = AlbumsMultiRelationshipDataDocument.fromJson(sample);

    test('parses identifier data and links', () {
      expect(parsed.data, isNotEmpty);
      expect(parsed.data.first, isA<ResourceIdentifier>());
      final links = sample['links'] as Map<String, dynamic>;
      final meta = links['meta'] as Map<String, dynamic>?;
      expect(parsed.links?.nextCursor, meta?['nextCursor']);
    });
  });

  group('SearchResultsMultiResourceDataDocument', () {
    final sample = sampleFromNamedSchema(
      'SearchResults_Multi_Resource_Data_Document',
    );
    final parsed = SearchResultsMultiResourceDataDocument.fromJson(sample);

    test('parses a list of searchResults resources', () {
      final data = sample['data'] as List<dynamic>;
      expect(parsed.data.length, data.length);
      final first = data.first as Map<String, dynamic>;
      final attributes = first['attributes'] as Map<String, dynamic>?;
      expect(parsed.data.first.attributes?.query, attributes?['query']);
    });
  });

  group('AlbumsItemsMultiRelationshipDataDocument', () {
    final sample = sampleFromNamedSchema(
      'Albums_Items_Multi_Relationship_Data_Document',
    );
    final parsed = AlbumsItemsMultiRelationshipDataDocument.fromJson(sample);

    test('parses item identifiers with meta', () {
      final first =
          (sample['data'] as List<dynamic>).first as Map<String, dynamic>;
      expect(parsed.data.first.id, first['id']);
      final meta = first['meta'] as Map<String, dynamic>;
      expect(parsed.data.first.meta?.trackNumber, meta['trackNumber']);
      expect(parsed.data.first.meta?.volumeNumber, meta['volumeNumber']);
    });
  });
}
