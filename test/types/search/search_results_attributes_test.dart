import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('SearchResultsAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = SearchResultsAttributes.fromJson({
        'trackingId': 'track-abc-123',
        'didYouMean': 'did you mean...',
      });
      expect(attrs.trackingId, 'track-abc-123');
      expect(attrs.didYouMean, 'did you mean...');
    });

    test('Should default to empty string for missing fields', () {
      final attrs = SearchResultsAttributes.fromJson(<String, dynamic>{});
      expect(attrs.trackingId, '');
      expect(attrs.didYouMean, isNull);
    });

    test('Should have correct Equatable props', () {
      const attrs = SearchResultsAttributes(
        trackingId: 'id',
        didYouMean: 'suggestion',
      );
      expect(attrs.props, ['id', 'suggestion']);
    });
  });
}
