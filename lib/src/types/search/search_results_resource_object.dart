import 'package:equatable/equatable.dart';

import 'search_results_attributes.dart';
import 'search_results_relationships.dart';

/// A JSON:API resource object representing search results.
///
/// See also: [SearchResultsAttributes], [SearchResultsRelationships]
class SearchResultsResourceObject extends Equatable {
  /// {@macro tidal.param.id}
  final String id;

  /// The resource type, always `searchResults`.
  final String type;

  /// The search result's attributes.
  final SearchResultsAttributes? attributes;

  /// Related catalog items matching the search query.
  final SearchResultsRelationships? relationships;

  const SearchResultsResourceObject({
    required this.id,
    required this.type,
    this.attributes,
    this.relationships,
  });

  factory SearchResultsResourceObject.fromJson(Map<String, dynamic> json) {
    return SearchResultsResourceObject(
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? 'searchResults',
      attributes: json['attributes'] != null
          ? SearchResultsAttributes.fromJson(
              json['attributes'] as Map<String, dynamic>,
            )
          : null,
      relationships: json['relationships'] != null
          ? SearchResultsRelationships.fromJson(
              json['relationships'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
