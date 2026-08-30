import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import '../shared/included_resource.dart';
import '../tidal_pagination.dart';
import 'tracks_resource_object.dart';

/// {@macro tidal.response.jsonApiDoc}
///
/// Contains a single [TracksResourceObject] in [data].
class TracksSingleResourceDataDocument extends Equatable {
  /// The track resource object.
  final TracksResourceObject data;

  /// Side-loaded resources requested via the `include` parameter.
  final List<IncludedResource>? included;

  /// Pagination links for navigating the response.
  final TidalPagination? links;

  const TracksSingleResourceDataDocument({
    required this.data,
    this.included,
    this.links,
  });

  factory TracksSingleResourceDataDocument.fromJson(Map<String, dynamic> json) {
    return TracksSingleResourceDataDocument(
      data: TracksResourceObject.fromJson(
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
