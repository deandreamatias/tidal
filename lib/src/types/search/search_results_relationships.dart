import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';

/// Relationships of a search result containing matching catalog items.
class SearchResultsRelationships extends Equatable {
  /// Matching albums.
  final RelationshipData? albums;

  /// Matching artists.
  final RelationshipData? artists;

  /// Matching tracks.
  final RelationshipData? tracks;

  /// Matching videos.
  final RelationshipData? videos;

  /// Matching playlists.
  final RelationshipData? playlists;

  /// Top hit results.
  final RelationshipData? topHits;

  const SearchResultsRelationships({
    this.albums,
    this.artists,
    this.tracks,
    this.videos,
    this.playlists,
    this.topHits,
  });

  factory SearchResultsRelationships.fromJson(Map<String, dynamic> json) {
    return SearchResultsRelationships(
      albums: json['albums'] != null
          ? RelationshipData.fromJson(json['albums'] as Map<String, dynamic>)
          : null,
      artists: json['artists'] != null
          ? RelationshipData.fromJson(json['artists'] as Map<String, dynamic>)
          : null,
      tracks: json['tracks'] != null
          ? RelationshipData.fromJson(json['tracks'] as Map<String, dynamic>)
          : null,
      videos: json['videos'] != null
          ? RelationshipData.fromJson(json['videos'] as Map<String, dynamic>)
          : null,
      playlists: json['playlists'] != null
          ? RelationshipData.fromJson(json['playlists'] as Map<String, dynamic>)
          : null,
      topHits: json['topHits'] != null
          ? RelationshipData.fromJson(json['topHits'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  List<Object?> get props => [
    albums,
    artists,
    tracks,
    videos,
    playlists,
    topHits,
  ];
}
