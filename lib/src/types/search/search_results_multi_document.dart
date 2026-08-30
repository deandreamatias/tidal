import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'search_results_resource_object.dart';

/// A JSON:API document containing multiple search result resources.
class SearchResultsMultiResourceDataDocument extends Equatable {
  /// The search result resources.
  final List<SearchResultsResourceObject> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const SearchResultsMultiResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory SearchResultsMultiResourceDataDocument.fromJson(
    Map<String, dynamic> json,
  ) {
    return SearchResultsMultiResourceDataDocument(
      data: pick(json, 'data').asListOrEmpty(
        (it) => SearchResultsResourceObject.fromJson(
          it.asMapOrThrow<String, dynamic>(),
        ),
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
