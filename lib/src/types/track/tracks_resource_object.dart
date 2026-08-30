import 'package:deep_pick/deep_pick.dart';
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
      id: pick(json, 'id').required().asStringOrThrow(),
      type: pick(json, 'type').required().asStringOrThrow(),
      attributes: pick(json, 'attributes').letOrNull(
        (it) => TracksAttributes.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      relationships: pick(json, 'relationships').letOrNull(
        (it) => TracksRelationships.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
