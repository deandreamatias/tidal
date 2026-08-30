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
        json['data'] as Map<String, dynamic>,
      ),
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
