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
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) => VideosResourceObject.fromJson(e as Map<String, dynamic>),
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
