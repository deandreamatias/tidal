import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';
import '../shared/resource_identifier.dart';

/// Relationships of a track resource.
class TracksRelationships extends Equatable {
  /// The album of the track.
  final RelationshipData? albums;

  /// The artists who performed the track.
  final RelationshipData? artists;

  /// The credits of the track.
  final RelationshipData? credits;

  /// The download of the track.
  final ResourceIdentifier? download;

  /// The genres of the track.
  final RelationshipData? genres;

  /// The lyrics of the track.
  final RelationshipData? lyrics;

  /// The metadata status of the track.
  final ResourceIdentifier? metadataStatus;

  /// The owners of the track.
  final RelationshipData? owners;

  /// The price configuration of the track.
  final ResourceIdentifier? priceConfig;

  /// The providers of the track.
  final RelationshipData? providers;

  /// The radio of the track.
  final RelationshipData? radio;

  /// The replacement of the track.
  final ResourceIdentifier? replacement;

  /// The shares of the track.
  final RelationshipData? shares;

  /// Tracks similar to this one.
  final RelationshipData? similarTracks;

  /// The source file of the track.
  final ResourceIdentifier? sourceFile;

  /// Tracks suggested for this one.
  final RelationshipData? suggestedTracks;

  /// The track statistics of the track.
  final ResourceIdentifier? trackStatistics;

  /// The usage rules of the track.
  final ResourceIdentifier? usageRules;

  const TracksRelationships({
    this.albums,
    this.artists,
    this.credits,
    this.download,
    this.genres,
    this.lyrics,
    this.metadataStatus,
    this.owners,
    this.priceConfig,
    this.providers,
    this.radio,
    this.replacement,
    this.shares,
    this.similarTracks,
    this.sourceFile,
    this.suggestedTracks,
    this.trackStatistics,
    this.usageRules,
  });

  factory TracksRelationships.fromJson(Map<String, dynamic> json) {
    return TracksRelationships(
      albums: relationshipDataFromJson(json, 'albums'),
      artists: relationshipDataFromJson(json, 'artists'),
      credits: relationshipDataFromJson(json, 'credits'),
      download: singleRelationshipIdentifierFromJson(json, 'download'),
      genres: relationshipDataFromJson(json, 'genres'),
      lyrics: relationshipDataFromJson(json, 'lyrics'),
      metadataStatus: singleRelationshipIdentifierFromJson(
        json,
        'metadataStatus',
      ),
      owners: relationshipDataFromJson(json, 'owners'),
      priceConfig: singleRelationshipIdentifierFromJson(json, 'priceConfig'),
      providers: relationshipDataFromJson(json, 'providers'),
      radio: relationshipDataFromJson(json, 'radio'),
      replacement: singleRelationshipIdentifierFromJson(json, 'replacement'),
      shares: relationshipDataFromJson(json, 'shares'),
      similarTracks: relationshipDataFromJson(json, 'similarTracks'),
      sourceFile: singleRelationshipIdentifierFromJson(json, 'sourceFile'),
      suggestedTracks: relationshipDataFromJson(json, 'suggestedTracks'),
      trackStatistics: singleRelationshipIdentifierFromJson(
        json,
        'trackStatistics',
      ),
      usageRules: singleRelationshipIdentifierFromJson(json, 'usageRules'),
    );
  }

  @override
  List<Object?> get props => [
    albums,
    artists,
    credits,
    download,
    genres,
    lyrics,
    metadataStatus,
    owners,
    priceConfig,
    providers,
    radio,
    replacement,
    shares,
    similarTracks,
    sourceFile,
    suggestedTracks,
    trackStatistics,
    usageRules,
  ];
}
