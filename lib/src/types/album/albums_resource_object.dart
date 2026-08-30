import 'package:deep_pick/deep_pick.dart';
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
      id: pick(json, 'id').required().asStringOrThrow(),
      type: pick(json, 'type').required().asStringOrThrow(),
      attributes: pick(json, 'attributes').letOrNull(
        (it) => AlbumsAttributes.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      relationships: pick(json, 'relationships').letOrNull(
        (it) => AlbumsRelationships.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [id, type, attributes, relationships];
}
