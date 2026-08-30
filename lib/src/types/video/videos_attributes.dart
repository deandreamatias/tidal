import 'package:equatable/equatable.dart';

import '../shared/catalog_enums.dart';
import '../shared/copyright.dart';
import '../shared/external_link.dart';

/// Attributes of a video resource.
class VideosAttributes extends Equatable {
  /// The availability modes of the video.
  final List<Availability>? availability;

  /// The copyright information of the video.
  final Copyright? copyright;

  /// The duration of the video.
  final String duration;

  /// Whether the video is explicit.
  final bool explicit;

  /// External links related to the video.
  final List<ExternalLink>? externalLinks;

  /// The International Standard Recording Code of the video.
  final String isrc;

  /// The popularity of the video.
  final double popularity;

  /// When the video was released.
  final String? releaseDate;

  /// The title of the video.
  final String title;

  /// The version of the video.
  final String? version;

  const VideosAttributes({
    this.availability,
    this.copyright,
    this.duration = '',
    this.explicit = false,
    this.externalLinks,
    this.isrc = '',
    this.popularity = 0.0,
    this.releaseDate,
    this.title = '',
    this.version,
  });

  factory VideosAttributes.fromJson(Map<String, dynamic> json) {
    return VideosAttributes(
      availability: (json['availability'] as List<dynamic>?)
          ?.map((e) => enumFromName(Availability.values, e))
          .whereType<Availability>()
          .toList(),
      copyright: json['copyright'] != null
          ? Copyright.fromJson(json['copyright'] as Map<String, dynamic>)
          : null,
      duration: json['duration'] as String? ?? '',
      explicit: json['explicit'] as bool? ?? false,
      externalLinks: (json['externalLinks'] as List<dynamic>?)
          ?.map((e) => ExternalLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      isrc: json['isrc'] as String? ?? '',
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      releaseDate: json['releaseDate'] as String?,
      title: json['title'] as String? ?? '',
      version: json['version'] as String?,
    );
  }

  @override
  List<Object?> get props => [
    availability,
    copyright,
    duration,
    explicit,
    externalLinks,
    isrc,
    popularity,
    releaseDate,
    title,
    version,
  ];
}
