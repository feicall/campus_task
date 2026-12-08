import 'package:material_ui/material_ui.dart';
import 'pages/dashboard_page.dart';
import 'theme/app_theme.dart';

void main() => runApp(const CampusTaskApp());

class CampusTaskApp extends StatelessWidget {
  const CampusTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusTask',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const DashboardPage(),
    );
  }
}