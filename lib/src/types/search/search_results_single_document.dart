import 'package:deep_pick/deep_pick.dart';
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
        pick(json, 'data').required().asMapOrThrow<String, dynamic>(),
      ),
      included: pick(json, 'included').asListOrNull(
        (it) => IncludedResource.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      links: pick(json, 'links').letOrNull(
        (it) => TidalPagination.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [data, included, links];
}
