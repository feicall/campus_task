import 'package:material_ui/material_ui.dart';

import '../repositories/task_repository.dart';
import '../services/database_service.dart';
import '../services/resource_service.dart';
import '../theme/app_theme.dart';
import '../views/resources_view.dart';
import '../views/robustness_lab_view.dart';
import '../views/task_list_view.dart';
import 'task_list_page.dart';
import 'dashboard_page.dart';
import 'tp2_page.dart';

class HubPage extends StatelessWidget {
  const HubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CampusTask',
          style: AppText.heading,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: false,
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.lg),
                  child: Text('Mes travaux\npratiques', style: AppText.display),
                ),
                const _TpTile(
                  title: 'TP2 · Modèle Task',
                  subtitle: 'Classe Task, toggle(), Future.delayed',
                  page: Tp2Page(),
                ),
                const _TpTile(
                  title: 'TP3 · Écran de liste',
                  subtitle: 'AppBar, ListView.builder, état vide',
                  page: DashboardPage(),
                ),
                const _TpTile(
                  title: 'TP4 · Saisie et navigation',
                  subtitle: 'Formulaire, validation, ajout d’une tâche',
                  page: TaskListPage(),
                ),
                _TpTile(
                  title: 'TP5 · MVVM et ViewModel',
                  subtitle: 'Séparation de l’état et de l’interface',
                  page: TaskListView(
                    title: 'TP5 · MVVM et ViewModel',
                    repository: InMemoryTaskRepository(),
                  ),
                ),
                _TpTile(
                  title: 'TP6 · Persistance SQLite',
                  subtitle: 'Repository, Service et base campus.db',
                  page: TaskListView(
                    title: 'TP6 · Persistance SQLite',
                    repository: SqliteTaskRepository(DatabaseService.instance),
                  ),
                ),
                _TpTile(
                  title: 'TP7 · Ressources distantes',
                  subtitle: 'HTTP, JSON et validation des données',
                  page: ResourcesView(service: HttpResourceService()),
                ),
                _TpTile(
                  title: 'TP8 · Robustesse et diagnostic',
                  subtitle: 'Texte agrandi, contraste et performance',
                  page: RobustnessLabView(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TpTile extends StatelessWidget {
  const _TpTile({
    required this.title,
    required this.subtitle,
    required this.page,
  });

  final String title;
  final String subtitle;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: radius,
          border: Border.all(color: AppColors.outline),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: radius),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
            ),
            minVerticalPadding: AppSpacing.md,
            leading: const Icon(
              Icons.assignment_outlined,
              color: AppColors.primary,
              size: 28,
            ),
            title: Text(title, style: AppText.title),
            subtitle: Text(subtitle, style: AppText.body),
            trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
            onTap: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => page));
            },
          ),
        ),
      ),
    );
  }
}
