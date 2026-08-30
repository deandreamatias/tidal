import 'package:equatable/equatable.dart';

import '../shared/relationship_data.dart';
import '../shared/resource_identifier.dart';

/// Relationships of a video resource.
class VideosRelationships extends Equatable {
  /// The album of the video.
  final RelationshipData? albums;

  /// The artists who performed the video.
  final RelationshipData? artists;

  /// The credits of the video.
  final RelationshipData? credits;

  /// The providers of the video.
  final RelationshipData? providers;

  /// The replacement of the video.
  final ResourceIdentifier? replacement;

  /// Videos similar to this one.
  final RelationshipData? similarVideos;

  /// Videos suggested for this one.
  final RelationshipData? suggestedVideos;

  /// The thumbnail art of the video.
  final RelationshipData? thumbnailArt;

  /// The usage rules of the video.
  final ResourceIdentifier? usageRules;

  const VideosRelationships({
    this.albums,
    this.artists,
    this.credits,
    this.providers,
    this.replacement,
    this.similarVideos,
    this.suggestedVideos,
    this.thumbnailArt,
    this.usageRules,
  });

  factory VideosRelationships.fromJson(Map<String, dynamic> json) {
    return VideosRelationships(
      albums: relationshipDataFromJson(json, 'albums'),
      artists: relationshipDataFromJson(json, 'artists'),
      credits: relationshipDataFromJson(json, 'credits'),
      providers: relationshipDataFromJson(json, 'providers'),
      replacement: singleRelationshipIdentifierFromJson(json, 'replacement'),
      similarVideos: relationshipDataFromJson(json, 'similarVideos'),
      suggestedVideos: relationshipDataFromJson(json, 'suggestedVideos'),
      thumbnailArt: relationshipDataFromJson(json, 'thumbnailArt'),
      usageRules: singleRelationshipIdentifierFromJson(json, 'usageRules'),
    );
  }

  @override
  List<Object?> get props => [
    albums,
    artists,
    credits,
    providers,
    replacement,
    similarVideos,
    suggestedVideos,
    thumbnailArt,
    usageRules,
  ];
}
