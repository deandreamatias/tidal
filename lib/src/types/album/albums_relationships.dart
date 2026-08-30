import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';

/// Relationships of an album resource.
class AlbumsRelationships extends Equatable {
  /// The artists who performed on the album.
  final RelationshipData? artists;

  /// The items (tracks) included in the album.
  final RelationshipData? items;

  /// The providers offering this album.
  final RelationshipData? providers;

  /// Albums similar to this one.
  final RelationshipData? similarAlbums;

  const AlbumsRelationships({
    this.artists,
    this.items,
    this.providers,
    this.similarAlbums,
  });

  factory AlbumsRelationships.fromJson(Map<String, dynamic> json) {
    return AlbumsRelationships(
      artists: json['artists'] != null
          ? RelationshipData.fromJson(json['artists'] as Map<String, dynamic>)
          : null,
      items: json['items'] != null
          ? RelationshipData.fromJson(json['items'] as Map<String, dynamic>)
          : null,
      providers: json['providers'] != null
          ? RelationshipData.fromJson(json['providers'] as Map<String, dynamic>)
          : null,
      similarAlbums: json['similarAlbums'] != null
          ? RelationshipData.fromJson(
              json['similarAlbums'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  @override
  List<Object?> get props => [artists, items, providers, similarAlbums];
}
