import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'task_list_page.dart';
import 'dashboard_page.dart';
import 'tp2_page.dart';

class HubPage extends StatelessWidget {
  const HubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CampusTask', style: AppText.heading),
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
              children: const [
                Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.lg),
                  child: Text('Mes travaux\npratiques', style: AppText.display),
                ),
                _TpTile(
                  title: 'TP2 · Modèle Task',
                  subtitle: 'Classe Task, toggle(), Future.delayed',
                  page: Tp2Page(),
                ),
                _TpTile(
                  title: 'TP3 · Écran de liste',
                  subtitle: 'AppBar, ListView.builder, état vide',
                  page: DashboardPage(),
                ),
                _TpTile(
                  title: 'TP4 · Saisie et navigation',
                  subtitle: 'Formulaire, validation, ajout d’une tâche',
                  page: TaskListPage(),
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
