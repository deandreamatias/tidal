import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'albums_resource_object.dart';

/// A JSON:API document containing a single album resource.
///
/// {@macro tidal.response.jsonApiDoc}
class AlbumsSingleResourceDataDocument extends Equatable {
  /// The primary album data for this response.
  final AlbumsResourceObject data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const AlbumsSingleResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory AlbumsSingleResourceDataDocument.fromJson(Map<String, dynamic> json) {
    return AlbumsSingleResourceDataDocument(
      data: AlbumsResourceObject.fromJson(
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
