import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';
import '../shared/resource_identifier.dart';

/// Relationships of an album resource.
class AlbumsRelationships extends Equatable {
  /// Album statistics associated with this album.
  final ResourceIdentifier? albumStatistics;

  /// The artists who performed on the album.
  final RelationshipData? artists;

  /// The cover art of the album.
  final RelationshipData? coverArt;

  /// The genres of the album.
  final RelationshipData? genres;

  /// The items (tracks) included in the album.
  final RelationshipData? items;

  /// The owners of the album.
  final RelationshipData? owners;

  /// The price configuration of the album.
  final ResourceIdentifier? priceConfig;

  /// The providers offering this album.
  final RelationshipData? providers;

  /// The replacement of the album.
  final ResourceIdentifier? replacement;

  /// The shares of the album.
  final RelationshipData? shares;

  /// Albums similar to this one.
  final RelationshipData? similarAlbums;

  /// The suggested cover arts of the album.
  final RelationshipData? suggestedCoverArts;

  /// The usage rules of the album.
  final ResourceIdentifier? usageRules;

  const AlbumsRelationships({
    this.albumStatistics,
    this.artists,
    this.coverArt,
    this.genres,
    this.items,
    this.owners,
    this.priceConfig,
    this.providers,
    this.replacement,
    this.shares,
    this.similarAlbums,
    this.suggestedCoverArts,
    this.usageRules,
  });

  factory AlbumsRelationships.fromJson(Map<String, dynamic> json) {
    return AlbumsRelationships(
      albumStatistics: singleRelationshipIdentifierFromJson(
        json,
        'albumStatistics',
      ),
      artists: relationshipDataFromJson(json, 'artists'),
      coverArt: relationshipDataFromJson(json, 'coverArt'),
      genres: relationshipDataFromJson(json, 'genres'),
      items: relationshipDataFromJson(json, 'items'),
      owners: relationshipDataFromJson(json, 'owners'),
      priceConfig: singleRelationshipIdentifierFromJson(json, 'priceConfig'),
      providers: relationshipDataFromJson(json, 'providers'),
      replacement: singleRelationshipIdentifierFromJson(json, 'replacement'),
      shares: relationshipDataFromJson(json, 'shares'),
      similarAlbums: relationshipDataFromJson(json, 'similarAlbums'),
      suggestedCoverArts: relationshipDataFromJson(json, 'suggestedCoverArts'),
      usageRules: singleRelationshipIdentifierFromJson(json, 'usageRules'),
    );
  }

  @override
  List<Object?> get props => [
    albumStatistics,
    artists,
    coverArt,
    genres,
    items,
    owners,
    priceConfig,
    providers,
    replacement,
    shares,
    similarAlbums,
    suggestedCoverArts,
    usageRules,
  ];
}
