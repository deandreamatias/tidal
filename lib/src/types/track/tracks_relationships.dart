import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';

/// Relationships of a track resource.
class TracksRelationships extends Equatable {
  /// Albums that contain this track.
  final RelationshipData? albums;

  /// Artists who performed this track.
  final RelationshipData? artists;

  /// Tracks similar to this one.
  final RelationshipData? similarTracks;

  /// Streaming providers offering this track.
  final RelationshipData? providers;

  /// Radio stations that feature this track.
  final RelationshipData? radio;

  const TracksRelationships({
    this.albums,
    this.artists,
    this.similarTracks,
    this.providers,
    this.radio,
  });

  factory TracksRelationships.fromJson(Map<String, dynamic> json) {
    return TracksRelationships(
      albums: json['albums'] != null
          ? RelationshipData.fromJson(json['albums'] as Map<String, dynamic>)
          : null,
      artists: json['artists'] != null
          ? RelationshipData.fromJson(json['artists'] as Map<String, dynamic>)
          : null,
      similarTracks: json['similarTracks'] != null
          ? RelationshipData.fromJson(
              json['similarTracks'] as Map<String, dynamic>,
            )
          : null,
      providers: json['providers'] != null
          ? RelationshipData.fromJson(json['providers'] as Map<String, dynamic>)
          : null,
      radio: json['radio'] != null
          ? RelationshipData.fromJson(json['radio'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  List<Object?> get props => [albums, artists, similarTracks, providers, radio];
}
