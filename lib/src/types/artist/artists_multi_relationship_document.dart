import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../shared/resource_identifier.dart';
import '../tidal_pagination.dart';

/// A JSON:API document containing a to-many relationship for artists.
class ArtistsMultiRelationshipDataDocument extends Equatable {
  /// The resource identifiers for the related resources.
  final List<ResourceIdentifier> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const ArtistsMultiRelationshipDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory ArtistsMultiRelationshipDataDocument.fromJson(
    Map<String, dynamic> json,
  ) {
    return ArtistsMultiRelationshipDataDocument(
      data: pick(json, 'data').asListOrEmpty(
        (it) => ResourceIdentifier.fromJson(it.asMapOrThrow<String, dynamic>()),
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
