import 'package:campus_task/models/task.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Task', () {
    test('toggle termine une tâche sans modifier l’objet d’origine', () {
      // Arrange
      const original = Task(id: 'task-1', title: 'Réviser Flutter');

      // Act
      final toggled = original.toggle();

      // Assert
      expect(toggled.done, isTrue);
      expect(toggled.id, 'task-1');
      expect(original.done, isFalse);
    });

    test('deux toggle successifs ramènent à l’état non terminé', () {
      // Arrange
      const original = Task(id: 'task-2', title: 'Faire les tests');

      // Act
      final first = original.toggle();
      final second = first.toggle();

      // Assert
      expect(first.done, isTrue);
      expect(second.done, isFalse);
      expect(second.id, 'task-2');
    });
  });
}
