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
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? 'artists',
      attributes: json['attributes'] != null
          ? ArtistsAttributes.fromJson(
              json['attributes'] as Map<String, dynamic>,
            )
          : null,
      relationships: json['relationships'] != null
          ? ArtistsRelationships.fromJson(
              json['relationships'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
