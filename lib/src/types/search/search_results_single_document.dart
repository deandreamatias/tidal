import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'search_results_resource_object.dart';

/// {@macro tidal.response.jsonApiDoc}
///
/// Contains a single [SearchResultsResourceObject] in [data].
class SearchResultsSingleResourceDataDocument extends Equatable {
  /// The search results resource object.
  final SearchResultsResourceObject data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const SearchResultsSingleResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory SearchResultsSingleResourceDataDocument.fromJson(
    Map<String, dynamic> json,
  ) {
    return SearchResultsSingleResourceDataDocument(
      data: SearchResultsResourceObject.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
      included: (json['included'] as List<dynamic>?)
          ?.map((e) => IncludedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      links: json['links'] != null
          ? TidalPagination.fromJson(json['links'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  List<Object?> get props => [data, included, links];
}
