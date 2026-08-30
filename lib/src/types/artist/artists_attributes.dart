import 'package:equatable/equatable.dart';

import '../shared/external_link.dart';
import '../shared/image_link.dart';

/// A role assigned to an artist (e.g. performer, composer).
class ArtistRole extends Equatable {
  /// The unique identifier for this role.
  final String id;

  /// The human-readable name of the role.
  final String name;

  const ArtistRole({required this.id, required this.name});

  factory ArtistRole.fromJson(Map<String, dynamic> json) {
    return ArtistRole(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [id, name];
}

/// Attributes of an artist resource in the TIDAL catalog.
///
/// See also:
/// - [ArtistsResourceObject]
/// - [ArtistRole]
class ArtistsAttributes extends Equatable {
  /// The artist's name.
  final String name;

  /// Popularity score from 0.00 to 1.00.
  final double popularity;

  /// Links to the artist's image.
  final List<ImageLink>? imageLinks;

  /// External URLs related to the artist.
  final List<ExternalLink>? externalLinks;

  /// Roles assigned to this artist.
  final List<ArtistRole>? roles;

  const ArtistsAttributes({
    required this.name,
    required this.popularity,
    this.imageLinks,
    this.externalLinks,
    this.roles,
  });

  factory ArtistsAttributes.fromJson(Map<String, dynamic> json) {
    return ArtistsAttributes(
      name: json['name'] as String? ?? '',
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      imageLinks: (json['imageLinks'] as List<dynamic>?)
          ?.map((e) => ImageLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      externalLinks: (json['externalLinks'] as List<dynamic>?)
          ?.map((e) => ExternalLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      roles: (json['roles'] as List<dynamic>?)
          ?.map((e) => ArtistRole.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [
    name,
    popularity,
    imageLinks,
    externalLinks,
    roles,
  ];
}
