/// Pagination links from a JSON:API collection response.
class TidalPagination {
  /// The cursor for the next page, or `null` if no more pages.
  final String? nextCursor;

  /// The URL of the current page.
  final String? selfUrl;

  const TidalPagination({this.nextCursor, this.selfUrl});

  /// Whether there are more pages available.
  bool get hasNextPage => nextCursor != null;

  factory TidalPagination.fromJson(Map<String, dynamic> json) {
    final links = json['links'] as Map<String, dynamic>?;
    return TidalPagination(
      nextCursor: links?['next'] as String?,
      selfUrl: links?['self'] as String?,
    );
  }
}
