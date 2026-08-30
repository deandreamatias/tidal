import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';
import '../shared/resource_identifier.dart';

/// Relationships of an artist resource.
class ArtistsRelationships extends Equatable {
  /// The albums of the artist.
  final RelationshipData? albums;

  /// The biography of the artist.
  final ResourceIdentifier? biography;

  /// The claim status of the artist.
  final ResourceIdentifier? claimStatus;

  /// The followers of the artist.
  final RelationshipData? followers;

  /// The artists that the artist is following.
  final RelationshipData? following;

  /// The owners of the artist.
  final RelationshipData? owners;

  /// The profile art of the artist.
  final RelationshipData? profileArt;

  /// The radio of the artist.
  final RelationshipData? radio;

  /// The roles of the artist.
  final RelationshipData? roles;

  /// Artists similar to this one.
  final RelationshipData? similarArtists;

  /// The track providers of the artist.
  final RelationshipData? trackProviders;

  /// The tracks of the artist.
  final RelationshipData? tracks;

  /// The videos of the artist.
  final RelationshipData? videos;

  const ArtistsRelationships({
    this.albums,
    this.biography,
    this.claimStatus,
    this.followers,
    this.following,
    this.owners,
    this.profileArt,
    this.radio,
    this.roles,
    this.similarArtists,
    this.trackProviders,
    this.tracks,
    this.videos,
  });

  factory ArtistsRelationships.fromJson(Map<String, dynamic> json) {
    return ArtistsRelationships(
      albums: relationshipDataFromJson(json, 'albums'),
      biography: singleRelationshipIdentifierFromJson(json, 'biography'),
      claimStatus: singleRelationshipIdentifierFromJson(json, 'claimStatus'),
      followers: relationshipDataFromJson(json, 'followers'),
      following: relationshipDataFromJson(json, 'following'),
      owners: relationshipDataFromJson(json, 'owners'),
      profileArt: relationshipDataFromJson(json, 'profileArt'),
      radio: relationshipDataFromJson(json, 'radio'),
      roles: relationshipDataFromJson(json, 'roles'),
      similarArtists: relationshipDataFromJson(json, 'similarArtists'),
      trackProviders: relationshipDataFromJson(json, 'trackProviders'),
      tracks: relationshipDataFromJson(json, 'tracks'),
      videos: relationshipDataFromJson(json, 'videos'),
    );
  }

  @override
  List<Object?> get props => [
    albums,
    biography,
    claimStatus,
    followers,
    following,
    owners,
    profileArt,
    radio,
    roles,
    similarArtists,
    trackProviders,
    tracks,
    videos,
  ];
}
