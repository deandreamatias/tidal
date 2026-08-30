import 'package:equatable/equatable.dart';

import 'tracks_attributes.dart';
import 'tracks_relationships.dart';

/// A JSON:API resource object representing a track.
///
/// See also: [TracksAttributes], [TracksRelationships]
class TracksResourceObject extends Equatable {
  /// {@macro tidal.param.id}
  final String id;

  /// The resource type, always `tracks`.
  final String type;

  /// The track's attributes.
  final TracksAttributes? attributes;

  /// Related resources for this track.
  final TracksRelationships? relationships;

  const TracksResourceObject({
    required this.id,
    required this.type,
    this.attributes,
    this.relationships,
  });

  factory TracksResourceObject.fromJson(Map<String, dynamic> json) {
    return TracksResourceObject(
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? 'tracks',
      attributes: json['attributes'] != null
          ? TracksAttributes.fromJson(
              json['attributes'] as Map<String, dynamic>,
            )
          : null,
      relationships: json['relationships'] != null
          ? TracksRelationships.fromJson(
              json['relationships'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
