import 'package:equatable/equatable.dart';

import '../shared/copyright.dart';
import '../shared/external_link.dart';
import '../shared/image_link.dart';

/// Attributes of a video resource in the TIDAL catalog.
///
/// See also: [VideosResourceObject]
class VideosAttributes extends Equatable {
  /// The title of the video.
  final String title;

  /// Optional version string complementing the [title].
  final String? version;

  /// International Standard Recording Code.
  final String isrc;

  /// Duration in ISO 8601 format, e.g. `PT30M5S`.
  final String duration;

  /// Copyright notice for the video.
  final Copyright? copyright;

  /// The date the video was released.
  final String? releaseDate;

  /// Whether the video contains explicit content.
  final bool explicit;

  /// Popularity score between 0 and 1.
  final double popularity;

  /// Markets where the video is available.
  final List<String>? availability;

  /// Image URLs for the video thumbnail and artwork.
  final List<ImageLink>? imageLinks;

  /// External links for the video on other platforms.
  final List<ExternalLink>? externalLinks;

  const VideosAttributes({
    required this.title,
    this.version,
    required this.isrc,
    required this.duration,
    this.copyright,
    this.releaseDate,
    required this.explicit,
    required this.popularity,
    this.availability,
    this.imageLinks,
    this.externalLinks,
  });

  factory VideosAttributes.fromJson(Map<String, dynamic> json) {
    return VideosAttributes(
      title: json['title'] as String? ?? '',
      version: json['version'] as String?,
      isrc: json['isrc'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      copyright: json['copyright'] != null
          ? Copyright.fromJson(json['copyright'] as Map<String, dynamic>)
          : null,
      releaseDate: json['releaseDate'] as String?,
      explicit: json['explicit'] as bool? ?? false,
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      availability: (json['availability'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      imageLinks: (json['imageLinks'] as List<dynamic>?)
          ?.map((e) => ImageLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      externalLinks: (json['externalLinks'] as List<dynamic>?)
          ?.map((e) => ExternalLink.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [
    title,
    version,
    isrc,
    duration,
    copyright,
    releaseDate,
    explicit,
    popularity,
    availability,
    imageLinks,
    externalLinks,
  ];
}
