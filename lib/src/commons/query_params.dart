/// A builder for URL query parameters following the JSON:API convention.
class QueryParams {
  final Map<String, String> _params = {};
  final Map<String, List<String>> _listParams = {};

  /// Adds a single query parameter.
  void add(String key, String value) {
    _params[key] = value;
  }

  /// Adds a JSON:API-style filter parameter.
  ///
  /// Produces `filter[field]=value` in the query string.
  void addFilter(String field, String value) {
    final key = 'filter[$field]';
    _listParams[key] ??= [];
    _listParams[key]!.add(value);
  }

  /// Sets the `include` parameter with the given relationship paths.
  ///
  /// {@macro tidal.param.include}
  void addInclude(List<String> includes) {
    _params['include'] = includes.join(',');
  }

  /// Sets the cursor for pagination.
  ///
  /// {@macro tidal.param.cursor}
  void addCursor(String? cursor) {
    if (cursor != null) {
      _params['page[cursor]'] = cursor;
    }
  }

  /// Builds and returns the query parameters as a map.
  Map<String, String> build() {
    final result = Map<String, String>.from(_params);
    for (final entry in _listParams.entries) {
      result[entry.key] = entry.value.join(
        '&${Uri.encodeComponent(entry.key)}=',
      );
    }
    return result;
  }

  /// Converts the query parameters to an encoded query string.
  String toQueryString() {
    final parts = <String>[];
    for (final entry in _listParams.entries) {
      for (final value in entry.value) {
        parts.add(
          '${Uri.encodeComponent(entry.key)}=${Uri.encodeComponent(value)}',
        );
      }
    }
    for (final entry in _params.entries) {
      parts.add(
        '${Uri.encodeComponent(entry.key)}=${Uri.encodeComponent(entry.value)}',
      );
    }
    return parts.join('&');
  }
}
