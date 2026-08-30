# TIDAL API v1 → v2 Migration Guide

> **Audience:** AI agents implementing the migration.
> **Scope:** Full migration of the Dart Tidal API client from TIDAL OpenAPI v1 to v2 (JSON:API).
> **Reference specs:**
> - OpenAPI: `https://tidal-music.github.io/tidal-api-reference/tidal-api-oas.json`
> - Android SDK: `https://github.com/tidal-music/tidal-sdk-android/tree/main/tidalapi`
> - iOS SDK: `https://github.com/tidal-music/tidal-sdk-ios`
> - Web SDK: `https://github.com/tidal-music/tidal-sdk-web`

---

## Table of Contents

1. [Architecture Overview](#1-architecture-overview)
2. [What Changes (v1 → v2)](#2-what-changes-v1--v2)
3. [Model Naming Convention](#3-model-naming-convention)
4. [JSON:API Response Format](#4-jsonapi-response-format)
5. [Phase 1: Foundation](#5-phase-1-foundation)
6. [Phase 2: Models](#6-phase-2-models)
7. [Phase 3: Auth](#7-phase-3-auth)
8. [Phase 4: Endpoints](#8-phase-4-endpoints)
9. [Phase 5: API Surface](#9-phase-5-api-surface)
10. [Phase 6: Cleanup](#10-phase-6-cleanup)
11. [Phase 7: Verification](#11-phase-7-verification)
12. [File Inventory](#12-file-inventory)
13. [Testing Strategy](#13-testing-strategy)

---

## 1. Architecture Overview

### Current (v1)

```
Tidal (abstract) → TidalImpl
  ├── ArtistAPI → ArtistAPIImpl → get_single_artist_impl.dart, etc.
  ├── AlbumAPI → AlbumAPIImpl → get_single_album_impl.dart, etc.
  ├── TrackAPI → TrackAPIImpl → get_single_track_impl.dart, etc.
  ├── VideoAPI → VideoAPIImpl → get_single_video_impl.dart, etc.
  └── SearchAPI → SearchAPIImpl → search_for_catalog_items_impl.dart

Auth: authorize.dart (POST to auth.tidal.com/v1/oauth2/token)
HTTP: package:http, Bearer token injection
Models: Equatable-based in lib/src/types/
```

### Target (v2)

```
Tidal (abstract) → TidalImpl
  ├── CredentialsProvider (interface)
  ├── ArtistAPI → ArtistAPIImpl → get_single_artist_impl.dart, etc.
  ├── AlbumAPI → AlbumAPIImpl → get_single_album_impl.dart, etc.
  ├── TrackAPI → TrackAPIImpl → get_single_track_impl.dart, etc.
  ├── VideoAPI → VideoAPIImpl → get_single_video_impl.dart, etc.
  └── SearchAPI → SearchAPIImpl → search_for_catalog_items_impl.dart

Auth: TokenRepository + RefreshCoordinator + CredentialsProvider
HTTP: package:http (unchanged)
Models: JSON:API resource objects in lib/src/types/{resource}/
```

### Key Dependencies (unchanged)

```yaml
dependencies:
  equatable: ^2.1.0
  http: ^1.6.0

dev_dependencies:
  lints: ^6.1.0
  test: ^1.31.2
```

No new dependencies are added. The migration is purely a code refactor.

---

## 2. What Changes (v1 → v2)

### Base URL

```
v1: https://openapi.tidal.com/
v2: https://openapi.tidal.com/v2
```

### Content-Type

```
v1: application/vnd.tidal.v1+json
v2: application/vnd.api+json
```

### Response Format

**v1 single resource:**
```json
{
  "resource": {
    "id": "123",
    "title": "Album",
    "artists": [{"id": "456", "name": "Artist"}]
  }
}
```

**v2 single resource (JSON:API):**
```json
{
  "data": {
    "id": "123",
    "type": "albums",
    "attributes": { "title": "Album" },
    "relationships": {
      "artists": { "data": [{"id": "456", "type": "artists"}] }
    }
  },
  "included": [
    { "id": "456", "type": "artists", "attributes": { "name": "Artist" } }
  ],
  "links": { "self": "/albums/123" }
}
```

**v1 collection:**
```json
{
  "data": [
    { "resource": { "id": "123", "title": "Album" } }
  ]
}
```

**v2 collection (JSON:API):**
```json
{
  "data": [
    {
      "id": "123",
      "type": "albums",
      "attributes": { "title": "Album" },
      "relationships": { "artists": { "data": [{"id": "456", "type": "artists"}] } }
    }
  ],
  "included": [
    { "id": "456", "type": "artists", "attributes": { "name": "Artist" } }
  ],
  "links": {
    "self": "/albums",
    "next": "/albums?page[cursor]=abc123"
  }
}
```

### Pagination

```
v1: offset/limit (not used in current code)
v2: cursor-based via page[cursor] + links.next
```

### Filtering

```
v1: /albums/byIds?ids=123,456
v2: /albums?filter[id]=123&filter[id]=456
```

```
v1: /albums/byBarcodeId?barcodeId=123
v2: /albums?filter[barcodeId]=123
```

### Includes (Side-loading)

```
v2 only: ?include=artists,coverArt
```

Related resources are side-loaded into the `included` array. Relationships not requested are **absent** (not empty).

### Duration Format

```
v1: 1805 (integer seconds)
v2: "PT30M5S" (ISO 8601)
```

### Popularity

```
v1: 56 (integer)
v2: 0.56 (decimal 0.00-1.00)
```

### Image Links

```
v1: { "url": "...", "width": 80, "height": 80 }
v2: { "href": "...", "meta": { "width": 80, "height": 80 } }
```

### IDs

```
v1: "123" (string, but often treated as integer)
v2: "123" (opaque string, never integer)
```

### Error Format

```
v1: { "errors": [{ "category": "...", "code": "...", "detail": "...", "field": "..." }] }
v2: { "errors": [{ "id": "...", "status": "400", "code": "...", "detail": "...", "source": { "parameter": "...", "pointer": "...", "header": "..." } }] }
```

### Search

```
v1: GET /search?query=beatles&countryCode=US
v2: GET /searchResults/beatles?countryCode=US
```

v2 search is a resource with relationships to albums, artists, tracks, videos, playlists, topHits.

---

## 3. Model Naming Convention

Follow the pattern used by all three official TIDAL SDKs (Android, iOS, Web):

### Per-Resource Model Set

For each resource type (albums, artists, tracks, videos), create these files:

```
{resource}_resource_object.dart   -- The JSON:API resource object
{resource}_attributes.dart        -- The attributes (data fields)
{resource}_relationships.dart     -- The relationships
{resource}_single_document.dart   -- Single resource response wrapper
{resource}_multi_document.dart    -- Collection response wrapper
```

### Naming Examples

| Model | Purpose |
|---|---|
| `AlbumsResourceObject` | `{"id": "...", "type": "albums", "attributes": {...}, "relationships": {...}}` |
| `AlbumsAttributes` | `{"title": "...", "barcodeId": "...", "duration": "..."}` |
| `AlbumsRelationships` | `{"artists": {"data": [...]}, "items": {"data": [...]}}` |
| `AlbumsSingleResourceDataDocument` | `{"data": AlbumsResourceObject, "included": [...], "links": {...}}` |
| `AlbumsMultiResourceDataDocument` | `{"data": [AlbumsResourceObject], "included": [...], "links": {...}}` |

### Relationship Document Models

For relationship sub-endpoints:

```
{resource}_multi_relationship_document.dart  -- to-many relationships
```

Example: `AlbumsMultiRelationshipDataDocument` for `GET /albums/{id}/relationships/artists`.

---

## 4. JSON:API Response Format

### Single Resource Document

```dart
class AlbumsSingleResourceDataDocument {
  final AlbumsResourceObject data;
  final List<IncludedResource>? included;
  final JsonApiLinks links;
}
```

### Multi Resource Document

```dart
class AlbumsMultiResourceDataDocument {
  final List<AlbumsResourceObject> data;
  final List<IncludedResource>? included;
  final JsonApiLinks links;
}
```

### Resource Object

```dart
class AlbumsResourceObject {
  final String id;
  final String type; // always "albums"
  final AlbumsAttributes? attributes;
  final AlbumsRelationships? relationships;
}
```

### Attributes

```dart
class AlbumsAttributes {
  final String title;
  final String barcodeId;
  final int numberOfVolumes;
  final int numberOfItems;
  final String duration; // ISO 8601 e.g. "PT41M5S"
  final bool explicit;
  final String? releaseDate;
  final String? copyright;
  final double popularity;
  final List<String>? availability;
  final List<String>? mediaTags;
  final List<ImageLink>? imageLinks;
  final List<ExternalLink>? externalLinks;
  final String type; // ALBUM, EP, SINGLE
}
```

### Relationships

```dart
class AlbumsRelationships {
  final RelationshipData? artists;
  final RelationshipData? items;
  final RelationshipData? providers;
  final RelationshipData? similarAlbums;
}

class RelationshipData {
  final List<ResourceIdentifier> data;
}

class ResourceIdentifier {
  final String id;
  final String type;
  final Map<String, dynamic>? meta; // optional, e.g. volumeNumber, trackNumber
}
```

### Included Resources (Side-loaded)

```dart
// The included array can contain any resource type.
// When parsing, match by (id, type) to resolve relationships.
class IncludedResource {
  final String id;
  final String type;
  final Map<String, dynamic> attributes;
}
```

### Links

```dart
class JsonApiLinks {
  final String? self_;
  final String? next;
}
```

### Error Document

```dart
class TidalApiErrorDocument {
  final List<TidalApiError> errors;
  final JsonApiLinks? links;
}

class TidalApiError {
  final String? id;
  final String? status;
  final String code;
  final String detail;
  final TidalApiErrorSource? source;
}

class TidalApiErrorSource {
  final String? parameter;
  final String? pointer;
  final String? header;
}
```

---

## 5. Phase 1: Foundation

### 5.1 — API Config

**Create `lib/src/commons/tidal_api_config.dart`**

```dart
const String tidalBaseUrl = 'https://openapi.tidal.com/v2';

const Map<String, String> tidalAcceptHeader = {
  'accept': 'application/vnd.api+json',
};

const Map<String, String> tidalContentTypeHeader = {
  'Content-Type': 'application/vnd.api+json',
};
```

### 5.2 — Query Parameter Builder

**Create `lib/src/commons/query_params.dart`**

A utility to build URL query parameters safely, replacing string concatenation.

```dart
class QueryParams {
  final Map<String, String> _params = {};
  final Map<String, List<String>> _listParams = {};

  void add(String key, String value) { _params[key] = value; }
  void addFilter(String field, String value) { _listParams['filter[$field]'] ??= []; _listParams['filter[$field]']!.add(value); }
  void addInclude(List<String> includes) { _params['include'] = includes.join(','); }
  void addCursor(String? cursor) { if (cursor != null) _params['page[cursor]'] = cursor; }

  Map<String, String> build() => {..._params, ..._listParams.map((k, v) => MapEntry(k, v.join('&$k=')))};
}
```

### 5.3 — JSON:API Response Models

**Create `lib/src/types/tidal_api_response.dart`**

Contains all JSON:API document types:
- `AlbumsSingleResourceDataDocument`
- `AlbumsMultiResourceDataDocument`
- `ArtistsSingleResourceDataDocument`
- `ArtistsMultiResourceDataDocument`
- `TracksSingleResourceDataDocument`
- `TracksMultiResourceDataDocument`
- `VideosSingleResourceDataDocument`
- `VideosMultiResourceDataDocument`
- `SearchResultsSingleResourceDataDocument`
- `AlbumsMultiRelationshipDataDocument`
- `ArtistsMultiRelationshipDataDocument`
- `TracksMultiRelationshipDataDocument`
- `VideosMultiRelationshipDataDocument`

Each has a `fromJson` factory that parses the JSON:API document structure.

### 5.4 — Rate Limit Model

**Create `lib/src/types/tidal_rate_limit.dart`**

```dart
class TidalRateLimit {
  final int remaining;
  final int burstCapacity;
  final int replenishRate;
  final int requestedTokens;
}
```

Parse from `X-RateLimit-*` response headers.

### 5.5 — Update Response Handler

**Edit `lib/src/commons/handle_http_response.dart`**

Current behavior:
- 200 → success callback
- 400 → `TidalError(BadRequestTidalErrorItem)`
- >400 → `TidalError(TidalErrorItem)`

New behavior:
- 200 → success callback (receives full JSON:API document)
- 400 → `TidalApiErrorDocument` (parse error document)
- 401 → trigger token refresh, retry
- 429 → retry with backoff
- >400 → `TidalApiErrorDocument`

### 5.6 — Delete Obsolete Commons

**Delete `lib/src/commons/handle_get_similar_response.dart`**

v1 similar responses returned `{data: [{resource: {id: "..."}}]}`. v2 relationship endpoints return `{data: [{id: "...", type: "..."}]}`. The new parsing is handled inline or via a shared `parseRelationshipIds` utility.

---

## 6. Phase 2: Models

### 6.1 — Albums

**Delete:**
- `lib/src/types/tidal_album.dart`

**Create `lib/src/types/album/`:**
- `albums_resource_object.dart`
- `albums_attributes.dart`
- `albums_relationships.dart`
- `albums_single_document.dart`
- `albums_multi_document.dart`
- `albums_multi_relationship_document.dart`

**AlbumsAttributes fields:**

| Field | Type | Notes |
|---|---|---|
| `title` | `String` | Required |
| `barcodeId` | `String` | Required |
| `numberOfVolumes` | `int` | Required |
| `numberOfItems` | `int` | Required |
| `duration` | `String` | ISO 8601, e.g. "PT41M5S" |
| `explicit` | `bool` | Required |
| `releaseDate` | `String?` | ISO 8601 date |
| `copyright` | `String?` | |
| `popularity` | `double` | 0.00-1.00 |
| `availability` | `List<String>?` | Enums: STREAM, DJ, STEM |
| `mediaTags` | `List<String>?` | e.g. "LOSSLESS" |
| `imageLinks` | `List<ImageLink>?` | |
| `externalLinks` | `List<ExternalLink>?` | |
| `type` | `String` | Enum: ALBUM, EP, SINGLE |

**AlbumsRelationships fields:**

| Field | Type |
|---|---|
| `artists` | `RelationshipData?` |
| `items` | `RelationshipData?` |
| `providers` | `RelationshipData?` |
| `similarAlbums` | `RelationshipData?` |

### 6.2 — Artists

**Delete:**
- `lib/src/types/tidal_artist.dart`

**Create `lib/src/types/artist/`:**
- `artists_resource_object.dart`
- `artists_attributes.dart`
- `artists_relationships.dart`
- `artists_single_document.dart`
- `artists_multi_document.dart`
- `artists_multi_relationship_document.dart`

**ArtistsAttributes fields:**

| Field | Type | Notes |
|---|---|---|
| `name` | `String` | Required |
| `popularity` | `double` | 0.00-1.00 |
| `imageLinks` | `List<ImageLink>?` | |
| `externalLinks` | `List<ExternalLink>?` | |
| `roles` | `List<ArtistRole>?` | |

**ArtistsRelationships fields:**

| Field | Type |
|---|---|
| `similarArtists` | `RelationshipData?` |
| `albums` | `RelationshipData?` |
| `tracks` | `RelationshipData?` |
| `videos` | `RelationshipData?` |
| `trackProviders` | `RelationshipData?` |
| `radio` | `RelationshipData?` |

### 6.3 — Tracks

**Delete:**
- `lib/src/types/tidal_media.dart`

**Create `lib/src/types/track/`:**
- `tracks_resource_object.dart`
- `tracks_attributes.dart`
- `tracks_relationships.dart`
- `tracks_single_document.dart`
- `tracks_multi_document.dart`
- `tracks_multi_relationship_document.dart`

**TracksAttributes fields:**

| Field | Type | Notes |
|---|---|---|
| `title` | `String` | Required |
| `version` | `String?` | Complements title |
| `isrc` | `String` | Required |
| `duration` | `String` | ISO 8601 |
| `copyright` | `String?` | |
| `explicit` | `bool` | Required |
| `popularity` | `double` | 0.00-1.00 |
| `availability` | `List<String>?` | |
| `mediaTags` | `List<String>?` | |
| `externalLinks` | `List<ExternalLink>?` | |

**TracksRelationships fields:**

| Field | Type |
|---|---|
| `albums` | `RelationshipData?` |
| `artists` | `RelationshipData?` |
| `similarTracks` | `RelationshipData?` |
| `providers` | `RelationshipData?` |
| `radio` | `RelationshipData?` |

### 6.4 — Videos

**Delete:**
- (videos use `TidalMedia` which is deleted with tracks)

**Create `lib/src/types/video/`:**
- `videos_resource_object.dart`
- `videos_attributes.dart`
- `videos_relationships.dart`
- `videos_single_document.dart`
- `videos_multi_document.dart`
- `videos_multi_relationship_document.dart`

**VideosAttributes fields:**

| Field | Type | Notes |
|---|---|---|
| `title` | `String` | Required |
| `version` | `String?` | |
| `isrc` | `String` | Required |
| `duration` | `String` | ISO 8601 |
| `copyright` | `String?` | |
| `releaseDate` | `String?` | |
| `explicit` | `bool` | Required |
| `popularity` | `double` | 0.00-1.00 |
| `availability` | `List<String>?` | |
| `imageLinks` | `List<ImageLink>?` | |
| `externalLinks` | `List<ExternalLink>?` | |

**VideosRelationships fields:**

| Field | Type |
|---|---|
| `albums` | `RelationshipData?` |
| `artists` | `RelationshipData?` |
| `providers` | `RelationshipData?` |

### 6.5 — Search

**Delete:**
- `lib/src/types/tidal_search_response.dart`

**Create `lib/src/types/search/`:**
- `search_results_resource_object.dart`
- `search_results_attributes.dart`
- `search_results_relationships.dart`
- `search_results_single_document.dart`

**SearchResultsAttributes fields:**

| Field | Type |
|---|---|
| `trackingId` | `String` |
| `didYouMean` | `String?` |

**SearchResultsRelationships fields:**

| Field | Type |
|---|---|
| `albums` | `RelationshipData?` |
| `artists` | `RelationshipData?` |
| `tracks` | `RelationshipData?` |
| `videos` | `RelationshipData?` |
| `playlists` | `RelationshipData?` |
| `topHits` | `RelationshipData?` |

### 6.6 — Shared Types

**Edit `lib/src/types/tidal_image.dart`:**

Fix bug: `height = json["width"]` → `height = json["height"]`

Update `fromJson` for v2 format:
```dart
// v2: { "href": "...", "meta": { "width": 80, "height": 80 } }
TidalImage.fromJson(Map<String, dynamic> json)
    : url = json['href'],
      width = json['meta']['width'],
      height = json['meta']['height'];
```

**Create `lib/src/types/shared/`:**
- `image_link.dart` — `ImageLink` (href, meta: {width, height})
- `external_link.dart` — `ExternalLink` (href, meta: {type})
- `resource_identifier.dart` — `ResourceIdentifier` (id, type, meta?)
- `relationship_data.dart` — `RelationshipData` (data: List<ResourceIdentifier>)
- `included_resource.dart` — `IncludedResource` (id, type, attributes)

**Edit `lib/src/types/tidal_error.dart`:**

Add v2 error types alongside existing v1 types:
```dart
class TidalApiError {
  final String? id;
  final String? status;
  final String code;
  final String detail;
  final TidalApiErrorSource? source;
}

class TidalApiErrorSource {
  final String? parameter;
  final String? pointer;
  final String? header;
}
```

**Create `lib/src/types/tidal_pagination.dart`:**

```dart
class TidalPagination {
  final String? nextCursor;
  final String? selfUrl;
  bool get hasNextPage => nextCursor != null;
}
```

### 6.7 — Delete Obsolete Models

- `lib/src/types/multiple_response.dart`
- `lib/src/types/multiple_response_item.dart`

---

## 7. Phase 3: Auth

### 7.1 — CredentialsProvider Interface

**Create `lib/src/authorization/credentials_provider.dart`**

```dart
abstract class CredentialsProvider {
  Future<TidalAuthToken> getCredentials({String? apiErrorSubStatus});
}
```

Follows the pattern from all three official SDKs. The API module consumes this interface; the auth module implements it.

### 7.2 — Token Repository

**Create `lib/src/authorization/token_repository.dart`**

Handles the full token lifecycle:

1. Check if stored tokens exist and are not expired (with 60s buffer)
2. If `clientSecret` changed → upgrade via `update_client` grant
3. If expired + has refresh token → `grant_type=refresh_token`
4. If no refresh token → `grant_type=client_credentials`
5. Thread safety via async mutex

### 7.3 — Refresh Coordinator

**Create `lib/src/authorization/refresh_coordinator.dart`**

Prevents concurrent token refresh (thundering herd). Multiple simultaneous `getCredentials()` calls are coalesced into a single refresh operation.

### 7.4 — Update Authorization

**Edit `lib/src/authorization/authorize.dart`:**

- Keep the existing `authorize()` function for initial token acquisition
- Add token refresh logic
- Add token upgrade logic (`update_client` grant)
- Add 60s expiry buffer

### 7.5 — Update Auth Token Model

**Edit `lib/src/authorization/tidal_auth_token.dart`:**

Add fields:
- `refreshToken` (String?)
- `expiresAt` (DateTime, computed from `createdAt + expiresIn`)
- `level` (enum: basic, client, user)

Keep `isTokenExpired()` but update to use 60s buffer:
```dart
bool get isTokenExpired => DateTime.now().isAfter(expiresAt.subtract(const Duration(seconds: 60)));
```

---

## 8. Phase 4: Endpoints

### 8.1 — Single Resource Endpoints

Each changes from `json["resource"]` parsing to JSON:API `data.attributes` parsing.

**Pattern for single resource:**

```dart
// OLD (v1):
handleHttpResponse(
  response: response,
  onSuccessfulResponse: (json) => TidalAlbum.fromJson(json["resource"]),
);

// NEW (v2):
handleHttpResponse(
  response: response,
  onSuccessfulResponse: (json) {
    final doc = AlbumsSingleResourceDataDocument.fromJson(json);
    return _resolveAlbum(doc.data, doc.included);
  },
);
```

**Resolution helper pattern:**

```dart
AlbumsResourceObject _resolveAlbum(AlbumsResourceObject album, List<IncludedResource>? included) {
  if (album.relationships?.artists != null && included != null) {
    final artistIds = album.relationships!.artists!.data.map((r) => r.id).toSet();
    final artists = included
        .where((r) => r.type == 'artists' && artistIds.contains(r.id))
        .map((r) => ArtistsResourceObject(id: r.id, type: r.type, attributes: ArtistsAttributes.fromJson(r.attributes)))
        .toList();
    // Attach resolved artists to album (may need a transient field or separate resolution)
  }
  return album;
}
```

**Files to update:**

| File | v1 Endpoint | v2 Endpoint | Key Change |
|---|---|---|---|
| `get_single_album_impl.dart` | `GET /albums/{id}` | `GET /albums/{id}?include=artists` | Parse JSON:API document, resolve artists from included |
| `get_single_artist_impl.dart` | `GET /artists/{id}` | `GET /artists/{id}` | Parse JSON:API document |
| `get_single_track_impl.dart` | `GET /tracks/{id}` | `GET /tracks/{id}?include=artists,albums` | Parse JSON:API document, resolve from included |
| `get_single_video_impl.dart` | `GET /videos/{id}` | `GET /videos/{id}?include=artists,albums` | Parse JSON:API document, resolve from included |

### 8.2 — Multiple Resource Endpoints

Change from `byIds` query params to `filter[id]` syntax.

**Pattern for multiple resources:**

```dart
// OLD (v1):
final urlIds = ids.map((id) => "ids=$id").join("&");
Uri.parse('$_endpointUrl?$urlIds&countryCode=$countryCode')

// NEW (v2):
final queryParams = QueryParams()
  ..add('countryCode', countryCode);
for (final id in ids) {
  queryParams.addFilter('id', id);
}
Uri.parse('$_endpointUrl?${Uri(queryParameters: queryParams.build()).query}')
```

**Files to update:**

| File | v1 Endpoint | v2 Endpoint |
|---|---|---|
| `get_multiple_albums_impl.dart` | `GET /albums/byIds?ids=` | `GET /albums?filter[id]=` |
| `get_multiple_artists_impl.dart` | `GET /artists?ids=` | `GET /artists?filter[id]=` |
| `get_multiple_tracks_impl.dart` | `GET /tracks?ids=` | `GET /tracks?filter[id]=` |
| `get_multiple_videos_impl.dart` | `GET /videos?ids=` | `GET /videos?filter[id]=` |
| `get_albums_by_barcode_id_impl.dart` | `GET /albums/byBarcodeId?barcodeId=` | `GET /albums?filter[barcodeId]=` |

### 8.3 — Relationship Endpoints

"Similar" endpoints become relationship sub-endpoints.

**Pattern for relationship endpoints:**

```dart
// OLD (v1):
GET /albums/{id}/similar → handleGetSimilarResponse (extracts IDs)

// NEW (v2):
GET /albums/{id}/relationships/similarAlbums → parse JSON:API relationship document
```

The v2 relationship endpoints return `{data: [{id: "...", type: "..."}]}` — resource identifiers, not full objects. If full data is needed, use `?include=similarAlbums` on the parent endpoint.

**Files to update:**

| File | v1 Endpoint | v2 Endpoint |
|---|---|---|
| `get_similar_albums_for_given_album_impl.dart` | `GET /albums/{id}/similar` | `GET /albums/{id}/relationships/similarAlbums` |
| `get_similar_artists_for_given_artist.dart` | `GET /artists/{id}/similar` | `GET /artists/{id}/relationships/similarArtists` |
| `get_similar_tracks_for_given_track.dart` | `GET /tracks/{id}/similar` | `GET /tracks/{id}/relationships/similarTracks` |
| `get_albums_by_artist_impl.dart` | `GET /artists/{id}/albums` | `GET /artists/{id}/relationships/albums` |

### 8.4 — Search Endpoint

| File | v1 Endpoint | v2 Endpoint |
|---|---|---|
| `search_for_catalog_items_impl.dart` | `GET /search?query=` | `GET /searchResults/{query}` |

Key changes:
- Query moves to path parameter
- Response is JSON:API document with relationships
- Add `?include=albums,artists,tracks,videos` to get full results

### 8.5 — Album Items (Orphaned → Exposed)

| File | v1 Endpoint | v2 Endpoint |
|---|---|---|
| `get_album_items_impl.dart` | `GET /albums/{id}/items` | `GET /albums/{id}/relationships/items` |

This endpoint exists but is not exposed via the `AlbumAPI` interface. Expose it in Phase 5.

---

## 9. Phase 5: API Surface

### 9.1 — Update AlbumAPI Interface

**Edit `lib/src/album/album_api.dart`:**

Changes:
- Add `include` parameter to `getSingleAlbum` (default: `['artists']`)
- Add `getAlbumItems` method (currently orphaned)
- Add optional `cursor` parameter to list methods
- Update return types to use new models
- Remove `getAlbumsByBarcodeId` (replaced by `getAlbums` with filter)

### 9.2 — Update ArtistAPI Interface

**Edit `lib/src/artist/artist_api.dart`:**

Changes:
- Add `include` parameter
- Add optional `cursor` parameter
- Update return types

### 9.3 — Update TrackAPI Interface

**Edit `lib/src/track/track_api.dart`:**

Changes:
- Add `include` parameter
- Add optional `cursor` parameter
- Update return types

### 9.4 — Update VideoAPI Interface

**Edit `lib/src/video/video_api.dart`:**

Changes:
- Add `include` parameter
- Add optional `cursor` parameter
- Update return types

### 9.5 — Update SearchAPI Interface

**Edit `lib/src/search/search_api.dart`:**

Changes:
- Query is now a path parameter
- Add `include` parameter
- Add `explicitFilter`, `deviceType`, `systemType`, `clientVersion` params
- Update `TidalSearchType` enum (add `playlist`, `topHit`)
- Update return type

### 9.6 — Update Tidal Base

**Edit `lib/src/tidal_base.dart`:**

- Keep abstract class structure
- Update method signatures to match new interfaces

**Edit `lib/src/tidal_impl.dart`:**

- Use `CredentialsProvider` pattern
- Inject credentials provider into sub-APIs

---

## 10. Phase 6: Cleanup

### 10.1 — Fix Bugs

- `TidalImage.fromJson` height bug (done in Phase 2)

### 10.2 — Remove Obsolete Code

- `lib/src/commons/handle_get_similar_response.dart`
- `lib/src/types/multiple_response.dart`
- `lib/src/types/multiple_response_item.dart`
- `lib/src/types/tidal_album.dart`
- `lib/src/types/tidal_artist.dart`
- `lib/src/types/tidal_media.dart`
- `lib/src/types/tidal_search_response.dart`

### 10.3 — Fix Param Forwarding

- `AlbumAPIImpl.getAlbumsByArtist` — pass `offset`/`limit` (now `cursor`) through

### 10.4 — Update Barrel Export

**Edit `lib/tidal.dart`:**

Update exports to include new types and remove old ones.

---

## 11. Phase 7: Verification

After completing all phases, run the following verification steps in order. **Do not skip any step.** Each step must pass before proceeding.

### 11.1 — Format Code

```bash
dart format .
```

This ensures all files follow the Dart formatter rules. Check the output for any files that were changed.

### 11.2 — Run Static Analysis

```bash
dart analyze
```

This runs the Dart linter with the project's `analysis_options.yaml` (uses `package:lints/recommended.yaml`). Fix all warnings and errors before proceeding.

If there are warnings or errors:
- Read the error message carefully
- Fix the issue in the relevant file
- Re-run `dart analyze` until clean

### 11.3 — Run Unit Tests

```bash
dart test
```

This runs all tests in the `test/` directory. All tests must pass.

If tests fail:
- Read the failure output carefully
- Determine if the test needs updating (due to model changes) or if the implementation has a bug
- Fix the issue
- Re-run `dart test` until all tests pass

### 11.4 — Run E2E / Integration Tests

If integration tests exist:

```bash
dart test integration_test/
```

Or if using `flutter test`:

```bash
flutter test integration_test/
```

If no integration tests exist yet, create at least one smoke test that:
1. Initializes the `Tidal` client with test credentials
2. Fetches a single album by ID
3. Fetches a single artist by ID
4. Fetches a single track by ID
5. Performs a search
6. Verifies the response models are correctly populated

### 11.5 — Verify All Endpoints Manually

Create a temporary test script or use the existing tests to verify each endpoint works against the live API:

| # | Endpoint | Expected Response |
|---|---|---|
| 1 | `GET /albums/{id}` | Single album with artists in `included` |
| 2 | `GET /albums?filter[id]=` | Multiple albums |
| 3 | `GET /albums?filter[barcodeId]=` | Albums by barcode |
| 4 | `GET /albums/{id}/relationships/items` | Album items |
| 5 | `GET /albums/{id}/relationships/similarAlbums` | Similar album IDs |
| 6 | `GET /artists/{id}/relationships/albums` | Albums by artist |
| 7 | `GET /artists/{id}` | Single artist |
| 8 | `GET /artists?filter[id]=` | Multiple artists |
| 9 | `GET /artists/{id}/relationships/similarArtists` | Similar artist IDs |
| 10 | `GET /tracks/{id}` | Single track with artists/albums in `included` |
| 11 | `GET /tracks?filter[id]=` | Multiple tracks |
| 12 | `GET /tracks/{id}/relationships/similarTracks` | Similar track IDs |
| 13 | `GET /videos/{id}` | Single video |
| 14 | `GET /videos?filter[id]=` | Multiple videos |
| 15 | `GET /searchResults/{query}` | Search results with relationships |

### 11.6 — Final Checklist

Before marking the migration complete, verify:

- [ ] `dart format .` — no files changed (already formatted)
- [ ] `dart analyze` — no errors, no warnings
- [ ] `dart test` — all tests pass
- [ ] All 15 endpoints return correct v2 JSON:API responses
- [ ] Relationship resolution from `included` array works
- [ ] Cursor-based pagination works (test with `?page[cursor]=`)
- [ ] Token refresh works (test with expired token)
- [ ] Error responses are correctly parsed (test with invalid ID)
- [ ] No v1 headers (`application/vnd.tidal.v1+json`) remain in codebase
- [ ] No v1 URL patterns (`/byIds`, `/byBarcodeId`, `/similar`) remain in codebase
- [ ] No references to deleted models (`MultipleResponse`, `TidalMedia`, `TidalAlbum`) remain
- [ ] Barrel export (`lib/tidal.dart`) exports all new public types

---

## 12. File Inventory

### New Files to Create

```
lib/src/commons/tidal_api_config.dart
lib/src/commons/query_params.dart
lib/src/authorization/credentials_provider.dart
lib/src/authorization/token_repository.dart
lib/src/authorization/refresh_coordinator.dart
lib/src/types/tidal_api_response.dart
lib/src/types/tidal_rate_limit.dart
lib/src/types/tidal_pagination.dart
lib/src/types/shared/image_link.dart
lib/src/types/shared/external_link.dart
lib/src/types/shared/resource_identifier.dart
lib/src/types/shared/relationship_data.dart
lib/src/types/shared/included_resource.dart
lib/src/types/album/albums_resource_object.dart
lib/src/types/album/albums_attributes.dart
lib/src/types/album/albums_relationships.dart
lib/src/types/album/albums_single_document.dart
lib/src/types/album/albums_multi_document.dart
lib/src/types/album/albums_multi_relationship_document.dart
lib/src/types/artist/artists_resource_object.dart
lib/src/types/artist/artists_attributes.dart
lib/src/types/artist/artists_relationships.dart
lib/src/types/artist/artists_single_document.dart
lib/src/types/artist/artists_multi_document.dart
lib/src/types/artist/artists_multi_relationship_document.dart
lib/src/types/track/tracks_resource_object.dart
lib/src/types/track/tracks_attributes.dart
lib/src/types/track/tracks_relationships.dart
lib/src/types/track/tracks_single_document.dart
lib/src/types/track/tracks_multi_document.dart
lib/src/types/track/tracks_multi_relationship_document.dart
lib/src/types/video/videos_resource_object.dart
lib/src/types/video/videos_attributes.dart
lib/src/types/video/videos_relationships.dart
lib/src/types/video/videos_single_document.dart
lib/src/types/video/videos_multi_document.dart
lib/src/types/video/videos_multi_relationship_document.dart
lib/src/types/search/search_results_resource_object.dart
lib/src/types/search/search_results_attributes.dart
lib/src/types/search/search_results_relationships.dart
lib/src/types/search/search_results_single_document.dart
```

### Files to Edit

```
lib/tidal.dart
lib/src/tidal_base.dart
lib/src/tidal_impl.dart
lib/src/authorization/authorize.dart
lib/src/authorization/tidal_auth_token.dart
lib/src/commons/handle_http_response.dart
lib/src/types/tidal_image.dart
lib/src/types/tidal_error.dart
lib/src/album/album_api.dart
lib/src/album/get_single_album_impl.dart
lib/src/album/get_multiple_albums_impl.dart
lib/src/album/get_albums_by_barcode_id_impl.dart
lib/src/album/get_albums_by_artist_impl.dart
lib/src/album/get_album_items_impl.dart
lib/src/album/get_similar_albums_for_given_album_impl.dart
lib/src/artist/artist_api.dart
lib/src/artist/get_single_artist_impl.dart
lib/src/artist/get_multiple_artists_impl.dart
lib/src/artist/get_similar_artists_for_given_artist.dart
lib/src/track/track_api.dart
lib/src/track/get_single_track_impl.dart
lib/src/track/get_multiple_tracks_impl.dart
lib/src/track/get_similar_tracks_for_given_track.dart
lib/src/video/video_api.dart
lib/src/video/get_single_video_impl.dart
lib/src/video/get_multiple_videos_impl.dart
lib/src/search/search_api.dart
lib/src/search/search_for_catalog_items_impl.dart
```

### Files to Delete

```
lib/src/commons/handle_get_similar_response.dart
lib/src/types/multiple_response.dart
lib/src/types/multiple_response_item.dart
lib/src/types/tidal_album.dart
lib/src/types/tidal_artist.dart
lib/src/types/tidal_media.dart
lib/src/types/tidal_search_response.dart
```

---

## 13. Testing Strategy

### Unit Tests

- Test each model's `fromJson` with sample JSON:API responses
- Test `QueryParams` builder
- Test `handleHttpResponse` with various status codes
- Test token refresh logic
- Test `CredentialsProvider` implementation

### Integration Tests

- Test full API flow with mock HTTP client
- Test pagination (cursor following)
- Test relationship resolution from `included` array

### Test Data

Use sample responses from the TIDAL OpenAPI spec:

```json
// Single album response
{
  "data": {
    "id": "251380836",
    "type": "albums",
    "attributes": {
      "title": "4:44",
      "barcodeId": "00602567925931",
      "numberOfVolumes": 1,
      "numberOfItems": 1,
      "duration": "PT41M5S",
      "explicit": true,
      "releaseDate": "2017-06-30",
      "copyright": "(P) 2017 UMG Recordings",
      "popularity": 0.56,
      "type": "ALBUM"
    },
    "relationships": {
      "artists": {
        "data": [{"id": "1566", "type": "artists"}]
      }
    }
  },
  "included": [
    {
      "id": "1566",
      "type": "artists",
      "attributes": {
        "name": "JAY Z",
        "popularity": 0.56
      }
    }
  ],
  "links": {
    "self": "/albums/251380836"
  }
}
```

---

## Implementation Order

1. **Phase 1** (Foundation) — Do first, everything depends on it
2. **Phase 2** (Models) — Do second, endpoints parse into these
3. **Phase 3** (Auth) — Can be done in parallel with Phase 2
4. **Phase 4** (Endpoints) — The bulk of the work, per-domain: album → artist → track → video → search
5. **Phase 5** (API Surface) — After endpoints are migrated
6. **Phase 6** (Cleanup) — Throughout
7. **Phase 7** (Verification) — After all phases complete, run format + analyze + tests

## Success Criteria

- [ ] `dart format .` passes with no changes
- [ ] `dart analyze` passes with no errors or warnings
- [ ] `dart test` passes all tests
- [ ] All 15 endpoints work with v2 API
- [ ] JSON:API response parsing works correctly
- [ ] Relationship resolution from `included` array works
- [ ] Cursor-based pagination works
- [ ] Token refresh works
- [ ] No v1 headers or URL patterns remain in codebase
- [ ] No references to deleted models remain
- [ ] No new dependencies added
- [ ] Code follows existing patterns (Equatable, abstract interfaces, standalone impl functions)
