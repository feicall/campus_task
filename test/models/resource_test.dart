import 'package:campus_task/models/resource.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Resource.fromJson', () {
    test('valide une ressource correcte', () {
      // Arrange
      const json = <String, dynamic>{
        'id': 12,
        'title': 'Documentation Flutter',
      };

      // Act
      final resource = Resource.fromJson(json);

      // Assert
      expect(resource.id, 12);
      expect(resource.title, 'Documentation Flutter');
    });

    test('lance une FormatException si id est invalide ou absent', () {
      expect(
        () => Resource.fromJson(<String, dynamic>{'title': 'Dart'}),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => Resource.fromJson(<String, dynamic>{'id': '12', 'title': 'Dart'}),
        throwsA(isA<FormatException>()),
      );
    });

    test('lance une FormatException si title est invalide ou absent', () {
      expect(
        () => Resource.fromJson(<String, dynamic>{'id': 12}),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => Resource.fromJson(<String, dynamic>{'id': 12, 'title': 42}),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
