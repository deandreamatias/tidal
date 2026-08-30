import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('SearchResultsAttributes', () {
    test('Should construct from JSON with all fields', () {
      final attrs = SearchResultsAttributes.fromJson({
        'trackingId': 'track-abc-123',
        'didYouMean': 'did you mean...',
        'query': 'jayz',
      });
      expect(attrs.trackingId, 'track-abc-123');
      expect(attrs.didYouMean, 'did you mean...');
      expect(attrs.query, 'jayz');
    });

    test('Should throw when required fields are missing', () {
      expect(
        () => SearchResultsAttributes.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final attrs = SearchResultsAttributes.fromJson({
        'trackingId': 'track-abc-123',
        'query': 'jayz',
      });
      expect(attrs.trackingId, 'track-abc-123');
      expect(attrs.didYouMean, isNull);
      expect(attrs.query, 'jayz');
    });

    test('Should have correct Equatable props', () {
      const attrs = SearchResultsAttributes(
        trackingId: 'id',
        didYouMean: 'suggestion',
        query: 'q',
      );
      expect(attrs.props, ['id', 'suggestion', 'q']);
    });
  });
}
