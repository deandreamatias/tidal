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
      albums: relationshipDataFromJson(json, 'albums'),
      artists: relationshipDataFromJson(json, 'artists'),
      tracks: relationshipDataFromJson(json, 'tracks'),
      videos: relationshipDataFromJson(json, 'videos'),
      playlists: relationshipDataFromJson(json, 'playlists'),
      topHits: relationshipDataFromJson(json, 'topHits'),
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
