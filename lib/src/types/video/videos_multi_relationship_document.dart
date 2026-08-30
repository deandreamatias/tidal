import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../shared/resource_identifier.dart';
import '../tidal_pagination.dart';

/// A JSON:API document containing a to-many relationship for videos.
class VideosMultiRelationshipDataDocument extends Equatable {
  /// Resource identifiers for the related videos.
  final List<ResourceIdentifier> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const VideosMultiRelationshipDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory VideosMultiRelationshipDataDocument.fromJson(
    Map<String, dynamic> json,
  ) {
    return VideosMultiRelationshipDataDocument(
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) => ResourceIdentifier.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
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
