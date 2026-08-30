import 'package:equatable/equatable.dart';

import '../shared/copyright.dart';
import '../shared/external_link.dart';

/// Attributes of a track resource in the TIDAL catalog.
///
/// See also: [TracksResourceObject]
class TracksAttributes extends Equatable {
  /// The title of the track.
  final String title;

  /// Optional version string complementing the [title].
  final String? version;

  /// International Standard Recording Code.
  final String isrc;

  /// Duration in ISO 8601 format, e.g. `PT30M5S`.
  final String duration;

  /// Copyright notice for the track.
  final Copyright? copyright;

  /// Whether the track contains explicit content.
  final bool explicit;

  /// Popularity score between 0 and 1.
  final double popularity;

  /// Markets where the track is available.
  final List<String>? availability;

  /// Media format tags such as `hi-res-lossless` or `dolby_atmos`.
  final List<String>? mediaTags;

  /// External links for the track on other platforms.
  final List<ExternalLink>? externalLinks;

  const TracksAttributes({
    required this.title,
    this.version,
    required this.isrc,
    required this.duration,
    this.copyright,
    required this.explicit,
    required this.popularity,
    this.availability,
    this.mediaTags,
    this.externalLinks,
  });

  factory TracksAttributes.fromJson(Map<String, dynamic> json) {
    return TracksAttributes(
      title: json['title'] as String? ?? '',
      version: json['version'] as String?,
      isrc: json['isrc'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      copyright: json['copyright'] != null
          ? Copyright.fromJson(json['copyright'] as Map<String, dynamic>)
          : null,
      explicit: json['explicit'] as bool? ?? false,
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      availability: (json['availability'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      mediaTags: (json['mediaTags'] as List<dynamic>?)
          ?.map((e) => e.toString())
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
    explicit,
    popularity,
    availability,
    mediaTags,
    externalLinks,
  ];
}
