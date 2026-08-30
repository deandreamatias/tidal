import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import 'artists_attributes.dart';
import 'artists_relationships.dart';

/// A JSON:API resource object representing an artist.
///
/// See also:
/// - [ArtistsAttributes]
/// - [ArtistsRelationships]
class ArtistsResourceObject extends Equatable {
  /// The unique identifier for this artist.
  final String id;

  /// The resource type, always `"artists"`.
  final String type;

  /// The artist's attribute data.
  final ArtistsAttributes? attributes;

  /// Related resources associated with this artist.
  final ArtistsRelationships? relationships;

  const ArtistsResourceObject({
    required this.id,
    required this.type,
    this.attributes,
    this.relationships,
  });

  factory ArtistsResourceObject.fromJson(Map<String, dynamic> json) {
    return ArtistsResourceObject(
      id: pick(json, 'id').required().asStringOrThrow(),
      type: pick(json, 'type').required().asStringOrThrow(),
      attributes: pick(json, 'attributes').letOrNull(
        (it) => ArtistsAttributes.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      relationships: pick(json, 'relationships').letOrNull(
        (it) =>
            ArtistsRelationships.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
