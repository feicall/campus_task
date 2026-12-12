import 'package:campus_task/models/task.dart';
import 'package:campus_task/theme/app_theme.dart';
import 'package:campus_task/views/task_list_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fakes.dart';

void main() {
  Widget app(TaskListView view) {
    return MaterialApp(theme: buildAppTheme(), home: view);
  }

  testWidgets('affiche l’état vide avec une liste factice vide', (
    tester,
  ) async {
    // Arrange
    final repository = FakeTaskRepository();

    // Act
    await tester.pumpWidget(app(TaskListView(repository: repository)));
    await tester.pumpAndSettle();

    // Assert
    expect(
      find.text('Ta liste est vide. Ajoute ta première tâche pour commencer.'),
      findsOneWidget,
    );
  });

  testWidgets('affiche trois titres et le compteur', (tester) async {
    // Arrange
    final repository = FakeTaskRepository(
      initialTasks: const <Task>[
        Task(id: '1', title: 'Réviser SQL'),
        Task(id: '2', title: 'Préparer Flutter', done: true),
        Task(id: '3', title: 'Rendre le rapport'),
      ],
    );

    // Act
    await tester.pumpWidget(app(TaskListView(repository: repository)));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Réviser SQL'), findsOneWidget);
    expect(find.text('Préparer Flutter'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Rendre le rapport'), 300);
    expect(find.text('Rendre le rapport'), findsOneWidget);
    expect(find.text('1/3'), findsOneWidget);
  });

  testWidgets('un appui sur une tâche la marque Terminée', (tester) async {
    // Arrange
    final repository = FakeTaskRepository(
      initialTasks: const <Task>[Task(id: '1', title: 'Réviser SQL')],
    );
    await tester.pumpWidget(app(TaskListView(repository: repository)));
    await tester.pumpAndSettle();

    // Act
    await tester.tap(find.text('Réviser SQL'));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Terminée'), findsOneWidget);
  });
}
