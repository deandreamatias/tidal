import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'videos_resource_object.dart';

/// {@macro tidal.response.jsonApiDoc}
///
/// Contains a list of [VideosResourceObject]s in [data].
class VideosMultiResourceDataDocument extends Equatable {
  /// The list of video resource objects.
  final List<VideosResourceObject> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const VideosMultiResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory VideosMultiResourceDataDocument.fromJson(Map<String, dynamic> json) {
    return VideosMultiResourceDataDocument(
      data: pick(json, 'data').asListOrEmpty(
        (it) => VideosResourceObject.fromJson(it.asMapOrThrow<String, dynamic>()),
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
