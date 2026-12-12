import 'package:campus_task/models/task.dart';
import 'package:campus_task/viewmodels/task_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';

void main() {
  group('TaskViewModel', () {
    test('load charge les tâches en succès', () async {
      // Arrange
      final repository = FakeTaskRepository(
        initialTasks: const <Task>[Task(id: '1', title: 'Réviser')],
      );
      final viewModel = TaskViewModel(repository);

      // Act
      await viewModel.load();

      // Assert
      expect(viewModel.isLoading, isFalse);
      expect(viewModel.tasks, hasLength(1));
      expect(viewModel.hasLoadFailed, isFalse);
      viewModel.dispose();
    });

    test('load signale un échec de lecture', () async {
      // Arrange
      final viewModel = TaskViewModel(FakeTaskRepository(failLoad: true));

      // Act
      await viewModel.load();

      // Assert
      expect(viewModel.hasLoadFailed, isTrue);
      expect(viewModel.errorMessage, contains('Impossible'));
      viewModel.dispose();
    });

    test('add nettoie le titre et l’ajoute', () async {
      // Arrange
      final repository = FakeTaskRepository();
      final viewModel = TaskViewModel(repository);

      // Act
      final saved = await viewModel.add('  Préparer   Flutter  ');

      // Assert
      expect(saved, isTrue);
      expect(viewModel.tasks.single.title, 'Préparer Flutter');
      viewModel.dispose();
    });

    test('add ignore un titre vide', () async {
      // Arrange
      final repository = FakeTaskRepository();
      final viewModel = TaskViewModel(repository);

      // Act
      final saved = await viewModel.add('   ');

      // Assert
      expect(saved, isFalse);
      expect(viewModel.tasks, isEmpty);
      viewModel.dispose();
    });

    test('add échoue sans modifier la liste', () async {
      // Arrange
      final viewModel = TaskViewModel(FakeTaskRepository(failWrites: true));

      // Act
      final saved = await viewModel.add('Nouvelle tâche');

      // Assert
      expect(saved, isFalse);
      expect(viewModel.tasks, isEmpty);
      expect(viewModel.errorMessage, contains('Impossible'));
      viewModel.dispose();
    });

    test('toggle sauvegarde puis inverse la tâche', () async {
      // Arrange
      final repository = FakeTaskRepository(
        initialTasks: const <Task>[Task(id: '1', title: 'TP')],
      );
      final viewModel = TaskViewModel(repository);
      await viewModel.load();

      // Act
      final saved = await viewModel.toggle('1');

      // Assert
      expect(saved, isTrue);
      expect(viewModel.doneCount, 1);
      viewModel.dispose();
    });

    test('clear sauvegarde une liste vide', () async {
      // Arrange
      final viewModel = TaskViewModel(
        FakeTaskRepository(
          initialTasks: const <Task>[Task(id: '1', title: 'TP')],
        ),
      );
      await viewModel.load();

      // Act
      final saved = await viewModel.clear();

      // Assert
      expect(saved, isTrue);
      expect(viewModel.tasks, isEmpty);
      viewModel.dispose();
    });

    test('filtres Toutes, À faire et Terminées', () async {
      // Arrange
      final viewModel = TaskViewModel(
        FakeTaskRepository(
          initialTasks: const <Task>[
            Task(id: '1', title: 'À faire'),
            Task(id: '2', title: 'Terminée', done: true),
          ],
        ),
      );
      await viewModel.load();

      // Act / Assert
      viewModel.setFilter(TaskFilter.todo);
      expect(viewModel.visibleTasks, hasLength(1));
      expect(viewModel.visibleTasks.single.done, isFalse);

      viewModel.setFilter(TaskFilter.done);
      expect(viewModel.visibleTasks, hasLength(1));
      expect(viewModel.visibleTasks.single.done, isTrue);

      viewModel.setFilter(TaskFilter.all);
      expect(viewModel.visibleTasks, hasLength(2));
      viewModel.dispose();
    });
  });
}
