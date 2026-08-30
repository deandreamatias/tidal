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
