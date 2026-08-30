import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

/// Attributes of a search result from the TIDAL catalog.
class SearchResultsAttributes extends Equatable {
  /// Unique identifier for this search query.
  final String trackingId;

  /// Suggested correction if the query may contain a typo.
  final String? didYouMean;

  /// The search query string.
  final String query;

  const SearchResultsAttributes({
    required this.trackingId,
    this.didYouMean,
    required this.query,
  });

  factory SearchResultsAttributes.fromJson(Map<String, dynamic> json) {
    return SearchResultsAttributes(
      trackingId: pick(json, 'trackingId').required().asStringOrThrow(),
      didYouMean: pick(json, 'didYouMean').asStringOrNull(),
      query: pick(json, 'query').required().asStringOrThrow(),
    );
  }

  @override
  List<Object?> get props => [trackingId, didYouMean, query];
}
