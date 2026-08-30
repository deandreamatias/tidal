import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';

/// Relationships of an artist resource.
class ArtistsRelationships extends Equatable {
  /// Artists similar to this one.
  final RelationshipData? similarArtists;

  /// Albums released by this artist.
  final RelationshipData? albums;

  /// Tracks performed by this artist.
  final RelationshipData? tracks;

  /// Videos by this artist.
  final RelationshipData? videos;

  /// Track streaming providers for this artist.
  final RelationshipData? trackProviders;

  /// Radio stations related to this artist.
  final RelationshipData? radio;

  const ArtistsRelationships({
    this.similarArtists,
    this.albums,
    this.tracks,
    this.videos,
    this.trackProviders,
    this.radio,
  });

  factory ArtistsRelationships.fromJson(Map<String, dynamic> json) {
    return ArtistsRelationships(
      similarArtists: json['similarArtists'] != null
          ? RelationshipData.fromJson(
              json['similarArtists'] as Map<String, dynamic>,
            )
          : null,
      albums: json['albums'] != null
          ? RelationshipData.fromJson(json['albums'] as Map<String, dynamic>)
          : null,
      tracks: json['tracks'] != null
          ? RelationshipData.fromJson(json['tracks'] as Map<String, dynamic>)
          : null,
      videos: json['videos'] != null
          ? RelationshipData.fromJson(json['videos'] as Map<String, dynamic>)
          : null,
      trackProviders: json['trackProviders'] != null
          ? RelationshipData.fromJson(
              json['trackProviders'] as Map<String, dynamic>,
            )
          : null,
      radio: json['radio'] != null
          ? RelationshipData.fromJson(json['radio'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  List<Object?> get props => [
    similarArtists,
    albums,
    tracks,
    videos,
    trackProviders,
    radio,
  ];
}
