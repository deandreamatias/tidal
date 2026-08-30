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

  factory TracksSingleResourceDataDocument.fromJson(
      Map<String, dynamic> json) {
    return TracksSingleResourceDataDocument(
      data: TracksResourceObject.fromJson(
          json['data'] as Map<String, dynamic>),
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
