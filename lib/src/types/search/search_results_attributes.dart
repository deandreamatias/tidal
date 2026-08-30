import 'package:equatable/equatable.dart';

/// Attributes of a search result from the TIDAL catalog.
class SearchResultsAttributes extends Equatable {
  /// Unique identifier for this search query.
  final String trackingId;

  /// Suggested correction if the query may contain a typo.
  final String? didYouMean;

  const SearchResultsAttributes({
    required this.trackingId,
    this.didYouMean,
  });

  factory SearchResultsAttributes.fromJson(Map<String, dynamic> json) {
    return SearchResultsAttributes(
      trackingId: json['trackingId'] as String? ?? '',
      didYouMean: json['didYouMean'] as String?,
    );
  }

  @override
  List<Object?> get props => [trackingId, didYouMean];
}
