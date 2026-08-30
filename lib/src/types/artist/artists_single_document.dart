import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'artists_resource_object.dart';

/// A JSON:API document containing a single artist resource.
///
/// {@macro tidal.response.jsonApiDoc}
class ArtistsSingleResourceDataDocument extends Equatable {
  /// The primary artist data for this response.
  final ArtistsResourceObject data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const ArtistsSingleResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory ArtistsSingleResourceDataDocument.fromJson(
    Map<String, dynamic> json,
  ) {
    return ArtistsSingleResourceDataDocument(
      data: ArtistsResourceObject.fromJson(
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
