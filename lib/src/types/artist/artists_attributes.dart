import 'package:equatable/equatable.dart';

import '../shared/catalog_enums.dart';
import '../shared/external_link.dart';

/// Attributes of an artist resource.
class ArtistsAttributes extends Equatable {
  /// Whether contributions are enabled for the artist.
  final bool? contributionsEnabled;

  /// The contribution sales pitch of the artist.
  final String? contributionsSalesPitch;

  /// External links related to the artist.
  final List<ExternalLink>? externalLinks;

  /// The handle of the artist.
  final String? handle;

  /// The name of the artist.
  final String name;

  /// The type of owner of the artist resource.
  final OwnerType? ownerType;

  /// The popularity of the artist.
  final double popularity;

  /// Whether the artist is spotlighted.
  final bool? spotlighted;

  const ArtistsAttributes({
    this.contributionsEnabled,
    this.contributionsSalesPitch,
    this.externalLinks,
    this.handle,
    this.name = '',
    this.ownerType,
    this.popularity = 0.0,
    this.spotlighted,
  });

  factory ArtistsAttributes.fromJson(Map<String, dynamic> json) {
    return ArtistsAttributes(
      contributionsEnabled: json['contributionsEnabled'] as bool?,
      contributionsSalesPitch: json['contributionsSalesPitch'] as String?,
      externalLinks: (json['externalLinks'] as List<dynamic>?)
          ?.map((e) => ExternalLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      handle: json['handle'] as String?,
      name: json['name'] as String? ?? '',
      ownerType: enumFromName(OwnerType.values, json['ownerType']),
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      spotlighted: json['spotlighted'] as bool?,
    );
  }

  @override
  List<Object?> get props => [
    contributionsEnabled,
    contributionsSalesPitch,
    externalLinks,
    handle,
    name,
    ownerType,
    popularity,
    spotlighted,
  ];
}
