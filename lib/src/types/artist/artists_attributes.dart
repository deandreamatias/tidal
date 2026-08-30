import 'package:deep_pick/deep_pick.dart';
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
      contributionsEnabled: pick(json, 'contributionsEnabled').asBoolOrNull(),
      contributionsSalesPitch: pick(
        json,
        'contributionsSalesPitch',
      ).asStringOrNull(),
      externalLinks: pick(json, 'externalLinks').asListOrNull(
        (it) => ExternalLink.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
      handle: pick(json, 'handle').asStringOrNull(),
      name: pick(json, 'name').required().asStringOrThrow(),
      ownerType: enumFromName(OwnerType.values, pick(json, 'ownerType').value),
      popularity: pick(json, 'popularity').required().asDoubleOrThrow(),
      spotlighted: pick(json, 'spotlighted').asBoolOrNull(),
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
