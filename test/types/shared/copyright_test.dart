import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('Copyright', () {
    test('Should construct from JSON with all fields', () {
      final copyright = Copyright.fromJson({'text': '© 2024 Test Label'});
      expect(copyright.text, '© 2024 Test Label');
    });

    test('Should default to empty string for missing text', () {
      final copyright = Copyright.fromJson(<String, dynamic>{});
      expect(copyright.text, '');
    });

    test('Should have correct Equatable props', () {
      const copyright = Copyright(text: '© 2024');
      expect(copyright.props, ['© 2024']);
    });
  });
}
