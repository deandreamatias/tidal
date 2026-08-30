import 'package:http/http.dart' as http;

import '../authorization/tidal_auth_token.dart';
import '../types/search/search_results_single_document.dart';
import 'search_for_catalog_items_impl.dart';

/// An interface for searching Tidal catalog items.
abstract class SearchAPI {
  /// Searches for Tidal catalog items based on the specified query.
  ///
  /// {@macro tidal.param.countryCode}
  ///
  /// {@macro tidal.param.include}
  Future<SearchResultsSingleResourceDataDocument> searchForCatalogItems({
    required String query,
    required String countryCode,
    List<String> include = const ['albums', 'artists', 'tracks', 'videos'],
  });
}

/// An implementation of the [SearchAPI] interface for accessing Tidal search interface.
///
/// Delegates each operation to a corresponding implementation function,
/// passing along the HTTP [client] and [tidalAuthToken] for authentication.
class SearchAPIImpl implements SearchAPI {
  /// The HTTP client used for API requests.
  final http.Client client;

  /// The authentication token for the TIDAL API.
  final TidalAuthToken tidalAuthToken;

  /// Creates a [SearchAPIImpl] with the given HTTP [client] and
  /// [tidalAuthToken].
  const SearchAPIImpl({required this.client, required this.tidalAuthToken});

  @override
  Future<SearchResultsSingleResourceDataDocument> searchForCatalogItems({
    required String query,
    required String countryCode,
    List<String> include = const ['albums', 'artists', 'tracks', 'videos'],
  }) => searchForCatalogItemsImpl(
    client,
    tidalAuthToken: tidalAuthToken,
    query: query,
    countryCode: countryCode,
    include: include,
  );
}
