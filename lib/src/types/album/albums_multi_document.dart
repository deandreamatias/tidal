import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'albums_resource_object.dart';

/// A JSON:API document containing multiple album resources.
///
/// {@macro tidal.response.jsonApiDoc}
class AlbumsMultiResourceDataDocument extends Equatable {
  /// The list of album resources returned by the request.
  final List<AlbumsResourceObject> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const AlbumsMultiResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory AlbumsMultiResourceDataDocument.fromJson(Map<String, dynamic> json) {
    return AlbumsMultiResourceDataDocument(
      data: pick(json, 'data').asListOrEmpty(
        (it) => AlbumsResourceObject.fromJson(it.asMapOrThrow<String, dynamic>()),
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
