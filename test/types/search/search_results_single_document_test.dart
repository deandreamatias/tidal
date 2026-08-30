import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('SearchResultsSingleResourceDataDocument', () {
    test('Should construct from JSON with data only', () {
      final doc = SearchResultsSingleResourceDataDocument.fromJson({
        'data': {'id': 'search-1', 'type': 'searchResults'},
      });
      expect(doc.data.id, 'search-1');
      expect(doc.included, isNull);
      expect(doc.links, isNull);
    });

    test('Should construct from JSON with all fields', () {
      final doc = SearchResultsSingleResourceDataDocument.fromJson({
        'data': {'id': 'search-1', 'type': 'searchResults'},
        'included': [
          {
            'id': 'album-1',
            'type': 'albums',
            'attributes': {'title': 'Album'},
          },
        ],
        'links': {
          'links': {'self': '/search?q=test'},
        },
      });
      expect(doc.data.id, 'search-1');
      expect(doc.included, hasLength(1));
      expect(doc.links, isNotNull);
    });

    test('Should have correct Equatable props', () {
      const obj = SearchResultsResourceObject(id: '1', type: 'searchResults');
      const doc = SearchResultsSingleResourceDataDocument(data: obj);
      expect(doc.props, [obj, null, null]);
    });
  });
}
