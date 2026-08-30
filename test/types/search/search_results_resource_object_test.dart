import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('SearchResultsResourceObject', () {
    test('Should construct from JSON with all fields', () {
      final obj = SearchResultsResourceObject.fromJson({
        'id': 'search-1',
        'type': 'searchResults',
        'attributes': {
          'trackingId': 'track-abc',
          'query': 'jayz',
          'didYouMean': 'did you mean...',
        },
        'relationships': {
          'albums': {
            'data': [
              {'id': '1', 'type': 'albums'},
            ],
          },
          'artists': {
            'data': [
              {'id': '1', 'type': 'artists'},
            ],
          },
        },
      });
      expect(obj.id, 'search-1');
      expect(obj.type, 'searchResults');
      expect(obj.attributes, isNotNull);
      expect(obj.attributes!.trackingId, 'track-abc');
      expect(obj.relationships, isNotNull);
    });

    test('Should throw when required fields are missing', () {
      expect(
        () => SearchResultsResourceObject.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should construct from JSON with only required fields', () {
      final obj = SearchResultsResourceObject.fromJson({
        'id': 'search-1',
        'type': 'searchResults',
      });
      expect(obj.id, 'search-1');
      expect(obj.type, 'searchResults');
      expect(obj.attributes, isNull);
      expect(obj.relationships, isNull);
    });

    test('Should have correct Equatable props', () {
      const obj = SearchResultsResourceObject(id: '1', type: 'searchResults');
      expect(obj.props, ['1', 'searchResults', null, null]);
    });
  });
}
