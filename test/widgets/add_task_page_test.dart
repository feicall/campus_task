import 'package:campus_task/pages/add_task_page.dart';
import 'package:campus_task/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget app(Widget home) {
    return MaterialApp(theme: buildAppTheme(), home: home);
  }

  testWidgets('champ vide affiche Titre obligatoire', (tester) async {
    // Arrange
    await tester.pumpWidget(app(const AddTaskPage()));

    // Act
    await tester.tap(find.text('Ajouter la tâche'));
    await tester.pump();

    // Assert
    expect(find.text('Titre obligatoire'), findsOneWidget);
  });

  testWidgets('titre ab affiche le message trop court', (tester) async {
    // Arrange
    await tester.pumpWidget(app(const AddTaskPage()));

    // Act
    await tester.enterText(find.byType(TextFormField), 'ab');
    await tester.tap(find.text('Ajouter la tâche'));
    await tester.pump();

    // Assert
    expect(
      find.text('Titre trop court (3 caractères minimum)'),
      findsOneWidget,
    );
  });

  testWidgets('titre valide ferme la page et renvoie le titre', (tester) async {
    // Arrange
    String? result;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  result = await Navigator.of(context).push<String>(
                    MaterialPageRoute(builder: (_) => const AddTaskPage()),
                  );
                },
                child: const Text('Ouvrir'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Ouvrir'));
    await tester.pumpAndSettle();

    // Act
    await tester.enterText(find.byType(TextFormField), 'Lire   Flutter');
    await tester.tap(find.text('Ajouter la tâche'));
    await tester.pumpAndSettle();

    // Assert
    expect(result, 'Lire Flutter');
  });
}
