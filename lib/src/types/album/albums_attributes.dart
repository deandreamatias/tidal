import 'package:equatable/equatable.dart';

import '../shared/copyright.dart';
import '../shared/external_link.dart';
import '../shared/image_link.dart';

/// Attributes of an album resource in the TIDAL catalog.
///
/// See also:
/// - [AlbumsResourceObject]
class AlbumsAttributes extends Equatable {
  /// The album title.
  final String title;

  /// The barcode identifier.
  final String barcodeId;

  /// The number of volumes in the album.
  final int numberOfVolumes;

  /// The number of items (discs) in the album.
  final int numberOfItems;

  /// Duration in ISO 8601 format, e.g. `PT41M5S`.
  final String duration;

  /// Whether the album contains explicit content.
  final bool explicit;

  /// The release date of the album, in ISO 8601 format.
  final String? releaseDate;

  /// The copyright holder for the album.
  final Copyright? copyright;

  /// Popularity score from 0.00 to 1.00.
  final double popularity;

  /// The countries or regions where the album is available.
  final List<String>? availability;

  /// Media tags describing the audio quality, e.g. `HI_RES`, `LOSSLESS`.
  final List<String>? mediaTags;

  /// Links to album artwork.
  final List<ImageLink>? imageLinks;

  /// External URLs related to the album.
  final List<ExternalLink>? externalLinks;

  /// Album type: `ALBUM`, `EP`, or `SINGLE`.
  final String type;

  const AlbumsAttributes({
    required this.title,
    required this.barcodeId,
    required this.numberOfVolumes,
    required this.numberOfItems,
    required this.duration,
    required this.explicit,
    this.releaseDate,
    this.copyright,
    required this.popularity,
    this.availability,
    this.mediaTags,
    this.imageLinks,
    this.externalLinks,
    required this.type,
  });

  factory AlbumsAttributes.fromJson(Map<String, dynamic> json) {
    return AlbumsAttributes(
      title: json['title'] as String? ?? '',
      barcodeId: json['barcodeId'] as String? ?? '',
      numberOfVolumes: json['numberOfVolumes'] as int? ?? 0,
      numberOfItems: json['numberOfItems'] as int? ?? 0,
      duration: json['duration'] as String? ?? '',
      explicit: json['explicit'] as bool? ?? false,
      releaseDate: json['releaseDate'] as String?,
      copyright: json['copyright'] != null
          ? Copyright.fromJson(json['copyright'] as Map<String, dynamic>)
          : null,
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      availability: (json['availability'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      mediaTags: (json['mediaTags'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      imageLinks: (json['imageLinks'] as List<dynamic>?)
          ?.map((e) => ImageLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      externalLinks: (json['externalLinks'] as List<dynamic>?)
          ?.map((e) => ExternalLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: json['type'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [
    title,
    barcodeId,
    numberOfVolumes,
    numberOfItems,
    duration,
    explicit,
    releaseDate,
    copyright,
    popularity,
    availability,
    mediaTags,
    imageLinks,
    externalLinks,
    type,
  ];
}
