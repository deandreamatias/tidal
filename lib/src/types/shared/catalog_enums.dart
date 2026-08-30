// ignore_for_file: constant_identifier_names
//
// Enum names intentionally equal the exact wire values used by the TIDAL API.

/// The type of an album, as defined by the TIDAL API.
enum AlbumType { ALBUM, EP, SINGLE }

/// The access type of a resource, controlling who can view it.
enum AccessType { PUBLIC, UNLISTED, PRIVATE }

/// The owner type of an artist resource.
enum OwnerType { LABEL, USER, MIXED }

/// A deprecated availability mode for a resource.
enum Availability { STREAM, DJ, STEM }

/// The musical key of a track, as defined by the TIDAL API.
enum MusicalKey { UNKNOWN, C, CSharp, D, Eb, E, F, FSharp, G, Ab, A, Bb, B }

/// The key scale of a track, as defined by the TIDAL API.
enum KeyScale {
  UNKNOWN,
  MAJOR,
  MINOR,
  AEOLIAN,
  BLUES,
  DORIAN,
  HARMONIC_MINOR,
  LOCRIAN,
  LYDIAN,
  MIXOLYDIAN,
  PENTATONIC_MAJOR,
  PHRYGIAN,
  MELODIC_MINOR,
  PENTATONIC_MINOR,
}

/// The type of an external link, as defined by the TIDAL API.
enum ExternalLinkMetaType {
  TIDAL_SHARING,
  TIDAL_USER_SHARING,
  TIDAL_AUTOPLAY_ANDROID,
  TIDAL_AUTOPLAY_IOS,
  TIDAL_AUTOPLAY_WEB,
  TWITTER,
  FACEBOOK,
  INSTAGRAM,
  TIKTOK,
  SNAPCHAT,
  OFFICIAL_HOMEPAGE,
  CASHAPP_CONTRIBUTIONS,
  ARTIST_CLAIM_PROVIDER_REDIRECT,
  STRIPE_AUTHORIZATION_REDIRECT,
  SQUARE_AUTHORIZATION_REDIRECT,
}

/// Looks up the enum value whose [Enum.name] equals [value].
///
/// Returns `null` when [value] does not match any of [values].
T? enumFromName<T extends Enum>(List<T> values, Object? value) {
  for (final enumValue in values) {
    if (enumValue.name == value) return enumValue;
  }
  return null;
}
