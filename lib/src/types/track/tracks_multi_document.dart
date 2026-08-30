import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'tracks_resource_object.dart';

/// {@macro tidal.response.jsonApiDoc}
///
/// Contains a list of [TracksResourceObject]s in [data].
class TracksMultiResourceDataDocument extends Equatable {
  /// The list of track resource objects.
  final List<TracksResourceObject> data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const TracksMultiResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory TracksMultiResourceDataDocument.fromJson(Map<String, dynamic> json) {
    return TracksMultiResourceDataDocument(
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) => TracksResourceObject.fromJson(e as Map<String, dynamic>),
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
