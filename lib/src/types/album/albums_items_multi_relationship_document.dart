import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'albums_items_resource_identifier.dart';

/// A JSON:API document containing the to-many `items` relationship of an album.
class AlbumsItemsMultiRelationshipDataDocument extends Equatable {
  /// The resource identifiers for the album items.
  final List<AlbumsItemsResourceIdentifier> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const AlbumsItemsMultiRelationshipDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory AlbumsItemsMultiRelationshipDataDocument.fromJson(
    Map<String, dynamic> json,
  ) {
    return AlbumsItemsMultiRelationshipDataDocument(
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) => AlbumsItemsResourceIdentifier.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
      included: pick(json, 'included').asListOrNull(
        (it) => IncludedResource.fromJson(it.value as Map<String, dynamic>),
      ),
      links: pick(json, 'links').letOrNull(
        (it) => TidalPagination.fromJson(it.value as Map<String, dynamic>),
      ),
    );
  }

  @override
  List<Object?> get props => [data, included, links];
}
