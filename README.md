# tidal

[![pub package](https://img.shields.io/pub/v/tidal.svg)](https://pub.dev/packages/tidal)

A Dart client for the [TIDAL](https://tidal.com) music streaming API.
Implements the
[TIDAL OpenAPI v2](https://tidal-music.github.io/tidal-api-reference/?accessTier=THIRD_PARTY)
using the [JSON:API](https://jsonapi.org/) specification.

## Features

- Album, Artist, Track, Video, and Search APIs
- JSON:API specification compliant responses
- Cursor-based pagination
- Automatic token refresh with OAuth2
- Relationship side-loading via `include` parameter

## Getting started

Register an application at the
[TIDAL Developer Portal](https://developer.tidal.com/documentation/overview)
to obtain client credentials, then:

```dart
final tidal = await Tidal.initialize(
  clientId: 'YOUR_CLIENT_ID',
  clientSecret: 'YOUR_CLIENT_SECRET',
);
```

## Usage

### Fetch an artist

```dart
final response = await tidal.artist.getSingleArtist(
  id: '7804',
  countryCode: 'US',
);
print(response.data.attributes?.name); // "JAY Z"
```

### Search the catalog

```dart
final results = await tidal.search.searchForCatalogItems(
  query: 'beatles',
  countryCode: 'US',
);
// Access albums, artists, tracks, videos from results.data.first.relationships
```

### Paginate results

```dart
final page1 = await tidal.album.getAlbumsByArtist(
  artistId: '7804',
  countryCode: 'US',
);

// Follow next page using cursor from previous response
final page2 = await tidal.album.getAlbumsByArtist(
  artistId: '7804',
  countryCode: 'US',
  cursor: page1.links?.nextCursor,
);
```

### Custom credentials provider

```dart
// For user-level OAuth or custom token management
final tidal = await Tidal.initializeWithCredentials(
  credentialsProvider: myCredentialsProvider,
);
```

## Disclaimer

This package is community-maintained and is **not** affiliated with, endorsed
by, or sponsored by TIDAL. "TIDAL" is a trademark of
[TIDAL Music AS](https://tidal.com). Trademarked names are used only to
describe compatibility and do not imply affiliation or endorsement.
