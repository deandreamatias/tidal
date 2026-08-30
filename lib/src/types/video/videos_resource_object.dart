import 'package:deep_pick/deep_pick.dart';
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
      id: pick(json, 'id').required().asStringOrThrow(),
      type: pick(json, 'type').required().asStringOrThrow(),
      attributes: pick(json, 'attributes').letOrNull(
        (it) => VideosAttributes.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      relationships: pick(json, 'relationships').letOrNull(
        (it) => VideosRelationships.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
