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
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ArtistsResourceObject.fromJson(e as Map<String, dynamic>),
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
