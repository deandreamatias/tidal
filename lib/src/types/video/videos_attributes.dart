import 'package:deep_pick/deep_pick.dart';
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
      availability: pick(json, 'availability')
          .asListOrNull((it) => enumFromName(Availability.values, it.value))
          ?.whereType<Availability>()
          .toList(),
      copyright: pick(
        json,
        'copyright',
      ).letOrNull(
        (it) => Copyright.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      duration: pick(json, 'duration').required().asStringOrThrow(),
      explicit: pick(json, 'explicit').required().asBoolOrThrow(),
      externalLinks: pick(json, 'externalLinks').asListOrNull(
        (it) => ExternalLink.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      isrc: pick(json, 'isrc').required().asStringOrThrow(),
      popularity: pick(json, 'popularity').required().asDoubleOrThrow(),
      releaseDate: pick(json, 'releaseDate').asStringOrNull(),
      title: pick(json, 'title').required().asStringOrThrow(),
      version: pick(json, 'version').asStringOrNull(),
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
