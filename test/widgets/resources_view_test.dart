import 'package:campus_task/theme/app_theme.dart';
import 'package:campus_task/views/resources_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fakes.dart';

void main() {
  testWidgets('affiche l’erreur et Réessayer pour un faux service en erreur', (
    tester,
  ) async {
    // Arrange
    final service = FakeResourceService(
      exception: Exception('réseau indisponible'),
    );

    // Act
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: ResourcesView(service: service),
      ),
    );
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Impossible de charger les ressources'), findsOneWidget);
    expect(
      find.text('Impossible de récupérer les ressources pour le moment.'),
      findsOneWidget,
    );
    expect(find.text('Réessayer'), findsOneWidget);
  });
}
