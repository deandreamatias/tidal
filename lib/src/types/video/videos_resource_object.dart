import 'package:equatable/equatable.dart';

import 'videos_attributes.dart';
import 'videos_relationships.dart';

/// A JSON:API resource object representing a video.
///
/// See also: [VideosAttributes], [VideosRelationships]
class VideosResourceObject extends Equatable {
  /// {@macro tidal.param.id}
  final String id;

  /// The resource type, always `videos`.
  final String type;

  /// The video's attributes.
  final VideosAttributes? attributes;

  /// Related resources for this video.
  final VideosRelationships? relationships;

  const VideosResourceObject({
    required this.id,
    required this.type,
    this.attributes,
    this.relationships,
  });

  factory VideosResourceObject.fromJson(Map<String, dynamic> json) {
    return VideosResourceObject(
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? 'videos',
      attributes: json['attributes'] != null
          ? VideosAttributes.fromJson(
              json['attributes'] as Map<String, dynamic>,
            )
          : null,
      relationships: json['relationships'] != null
          ? VideosRelationships.fromJson(
              json['relationships'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
