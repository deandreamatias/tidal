import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';

/// Relationships of a video resource.
class VideosRelationships extends Equatable {
  /// Albums that contain this video.
  final RelationshipData? albums;

  /// Artists who performed this video.
  final RelationshipData? artists;

  /// Streaming providers offering this video.
  final RelationshipData? providers;

  const VideosRelationships({this.albums, this.artists, this.providers});

  factory VideosRelationships.fromJson(Map<String, dynamic> json) {
    return VideosRelationships(
      albums: json['albums'] != null
          ? RelationshipData.fromJson(json['albums'] as Map<String, dynamic>)
          : null,
      artists: json['artists'] != null
          ? RelationshipData.fromJson(json['artists'] as Map<String, dynamic>)
          : null,
      providers: json['providers'] != null
          ? RelationshipData.fromJson(json['providers'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  List<Object?> get props => [albums, artists, providers];
}
