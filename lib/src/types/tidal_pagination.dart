import 'package:deep_pick/deep_pick.dart';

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
    return TidalPagination(
      nextCursor: pick(json, 'meta', 'nextCursor').asStringOrNull(),
      selfUrl: pick(json, 'self').asStringOrNull(),
      nextUrl: pick(json, 'next').asStringOrNull(),
    );
  }
}
