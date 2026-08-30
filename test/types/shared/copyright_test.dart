import 'package:deep_pick/deep_pick.dart';
import 'package:test/test.dart';
import 'package:tidal/tidal.dart';

void main() {
  group('Copyright', () {
    test('Should construct from JSON with all fields', () {
      final copyright = Copyright.fromJson({'text': '© 2024 Test Label'});
      expect(copyright.text, '© 2024 Test Label');
    });

    test('Should throw when text is missing', () {
      expect(
        () => Copyright.fromJson(<String, dynamic>{}),
        throwsA(isA<PickException>()),
      );
    });

    test('Should have correct Equatable props', () {
      const copyright = Copyright(text: '© 2024');
      expect(copyright.props, ['© 2024']);
    });
  });
}
