import 'package:campus_task/theme/app_theme.dart';
import 'package:campus_task/widgets/profile_avatar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('affiche F pour Feïçall', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: const Scaffold(
          body: Center(child: ProfileAvatar(name: 'Feïçall')),
        ),
      ),
    );

    expect(find.text('F'), findsOneWidget);
  });

  testWidgets('affiche A pour alice', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: const Scaffold(
          body: Center(child: ProfileAvatar(name: 'alice')),
        ),
      ),
    );

    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('appelle onTap quand on touche l’avatar', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: Scaffold(
          body: Center(
            child: ProfileAvatar(name: 'Feïçall', onTap: () => tapped = true),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(ProfileAvatar));
    await tester.pump();

    expect(tapped, isTrue);
  });
}
