import 'package:equatable/equatable.dart';

import 'albums_attributes.dart';
import 'albums_relationships.dart';

/// A JSON:API resource object representing an album.
///
/// See also:
/// - [AlbumsAttributes]
/// - [AlbumsRelationships]
class AlbumsResourceObject extends Equatable {
  /// The unique identifier for this album.
  final String id;

  /// The resource type, always `"albums"`.
  final String type;

  /// The album's attribute data.
  final AlbumsAttributes? attributes;

  /// Related resources associated with this album.
  final AlbumsRelationships? relationships;

  const AlbumsResourceObject({
    required this.id,
    required this.type,
    this.attributes,
    this.relationships,
  });

  factory AlbumsResourceObject.fromJson(Map<String, dynamic> json) {
    return AlbumsResourceObject(
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? 'albums',
      attributes: json['attributes'] != null
          ? AlbumsAttributes.fromJson(
              json['attributes'] as Map<String, dynamic>,
            )
          : null,
      relationships: json['relationships'] != null
          ? AlbumsRelationships.fromJson(
              json['relationships'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
