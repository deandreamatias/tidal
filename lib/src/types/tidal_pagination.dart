/// Pagination links from a JSON:API collection response.
class TidalPagination {
  /// The cursor for the next page, or `null` if no more pages.
  final String? nextCursor;

  /// The URL of the current page.
  final String? selfUrl;

  /// The URL of the next page, or `null` if no more pages.
  final String? nextUrl;

  const TidalPagination({this.nextCursor, this.selfUrl, this.nextUrl});

  /// Whether there are more pages available.
  bool get hasNextPage => nextCursor != null;

  /// Parses a JSON:API `links` object in the shape `{self, next, meta}`.
  factory TidalPagination.fromJson(Map<String, dynamic> json) {
    final meta = json['meta'] as Map<String, dynamic>?;
    return TidalPagination(
      nextCursor: meta?['nextCursor'] as String?,
      selfUrl: json['self'] as String?,
      nextUrl: json['next'] as String?,
    );
  }
}
