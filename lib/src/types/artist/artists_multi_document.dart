import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'artists_resource_object.dart';

/// A JSON:API document containing multiple artist resources.
///
/// {@macro tidal.response.jsonApiDoc}
class ArtistsMultiResourceDataDocument extends Equatable {
  /// The list of artist resources returned by the request.
  final List<ArtistsResourceObject> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const ArtistsMultiResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory ArtistsMultiResourceDataDocument.fromJson(Map<String, dynamic> json) {
    return ArtistsMultiResourceDataDocument(
      data: pick(json, 'data').asListOrEmpty(
        (it) =>
            ArtistsResourceObject.fromJson(it.asMapOrThrow<String, dynamic>()),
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
