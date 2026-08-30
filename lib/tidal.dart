/// A Dart client library for the [TIDAL](https://tidal.com) music streaming API.
///
/// ```dart
/// import 'package:tidal/tidal.dart';
///
/// final tidal = await Tidal.initialize(
///   clientId: 'YOUR_CLIENT_ID',
///   clientSecret: 'YOUR_CLIENT_SECRET',
/// );
///
/// final response = await tidal.artist.getSingleArtist(
///   id: '7804',
///   countryCode: 'US',
/// );
/// print(response.data.attributes?.name); // "JAY Z"
///
/// tidal.dispose();
/// ```
///
/// ## Getting started
///
/// Register an application at the
/// [TIDAL Developer Portal](https://developer.tidal.com/) to obtain client
/// credentials, then call [Tidal.initialize].
///
/// All responses follow the [JSON:API](https://jsonapi.org/) specification.
/// Related resources are side-loaded into the `included` array when requested
/// via the `include` parameter.
///
/// {@template tidal.param.countryCode}
/// The ISO 3166-1 alpha-2 country code for regional content filtering.
/// {@endtemplate}
///
/// {@template tidal.param.include}
/// A list of relationship paths to side-load into the response's `included`
/// array. Defaults to the resource's primary relationships.
/// {@endtemplate}
///
/// {@template tidal.param.cursor}
/// An opaque cursor from a previous response's `links.next` for cursor-based
/// pagination. Pass `null` to start from the first page.
/// {@endtemplate}
///
/// {@template tidal.param.id}
/// The unique identifier of the resource.
/// {@endtemplate}
///
/// {@template tidal.response.jsonApiDoc}
/// The response follows the JSON:API specification. Related resources
/// requested via `include` are side-loaded in the `included` array.
/// Pagination info is in `links.next`.
/// {@endtemplate}
library;

// Core
export 'src/tidal_base.dart';

// Auth
export 'src/authorization/tidal_auth_token.dart';

// Shared types
export 'src/types/shared/catalog_enums.dart';
export 'src/types/shared/image_link.dart';
export 'src/types/shared/external_link.dart';
export 'src/types/shared/resource_identifier.dart';
export 'src/types/shared/relationship_data.dart';
export 'src/types/shared/included_resource.dart';
export 'src/types/shared/copyright.dart';

// Album types
export 'src/types/album/albums_single_document.dart';
export 'src/types/album/albums_multi_document.dart';
export 'src/types/album/albums_multi_relationship_document.dart';
export 'src/types/album/albums_items_resource_identifier.dart';
export 'src/types/album/albums_items_multi_relationship_document.dart';
export 'src/types/album/albums_resource_object.dart';
export 'src/types/album/albums_attributes.dart';
export 'src/types/album/albums_relationships.dart';

// Artist types
export 'src/types/artist/artists_single_document.dart';
export 'src/types/artist/artists_multi_document.dart';
export 'src/types/artist/artists_multi_relationship_document.dart';
export 'src/types/artist/artists_resource_object.dart';
export 'src/types/artist/artists_attributes.dart';
export 'src/types/artist/artists_relationships.dart';

// Track types
export 'src/types/track/tracks_single_document.dart';
export 'src/types/track/tracks_multi_document.dart';
export 'src/types/track/tracks_multi_relationship_document.dart';
export 'src/types/track/tracks_resource_object.dart';
export 'src/types/track/tracks_attributes.dart';
export 'src/types/track/tracks_relationships.dart';

// Video types
export 'src/types/video/videos_single_document.dart';
export 'src/types/video/videos_multi_document.dart';
export 'src/types/video/videos_resource_object.dart';
export 'src/types/video/videos_attributes.dart';
export 'src/types/video/videos_relationships.dart';

// Search types
export 'src/types/search/search_results_single_document.dart';
export 'src/types/search/search_results_multi_document.dart';
export 'src/types/search/search_results_resource_object.dart';
export 'src/types/search/search_results_attributes.dart';
export 'src/types/search/search_results_relationships.dart';

// Pagination, errors, rate limit
export 'src/types/tidal_pagination.dart';
export 'src/types/tidal_error.dart';
export 'src/types/tidal_rate_limit.dart';
export 'src/types/tidal_parse_exception.dart';
