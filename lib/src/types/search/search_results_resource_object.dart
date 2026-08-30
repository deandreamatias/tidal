import 'package:deep_pick/deep_pick.dart';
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
      id: pick(json, 'id').required().asStringOrThrow(),
      type: pick(json, 'type').required().asStringOrThrow(),
      attributes: pick(json, 'attributes').letOrNull(
        (it) =>
            SearchResultsAttributes.fromJson(it.value as Map<String, dynamic>),
      ),
      relationships: pick(json, 'relationships').letOrNull(
        (it) => SearchResultsRelationships.fromJson(
          it.value as Map<String, dynamic>,
        ),
      ),
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
