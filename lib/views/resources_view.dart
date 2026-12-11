import 'package:material_ui/material_ui.dart';

import '../models/resource.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../services/database_service.dart';
import '../services/resource_service.dart';
import '../theme/app_theme.dart';
import '../viewmodels/resource_view_model.dart';
import '../widgets/empty_state.dart';
import '../widgets/skeleton_box.dart';

class ResourcesView extends StatefulWidget {
  const ResourcesView({super.key, required this.service});

  final ResourceService service;

  @override
  State<ResourcesView> createState() => _ResourcesViewState();
}

class _ResourcesViewState extends State<ResourcesView> {
  late final ResourceViewModel _viewModel;
  final SqliteTaskRepository _taskRepository = SqliteTaskRepository(
    DatabaseService.instance,
  );

  @override
  void initState() {
    super.initState();
    _viewModel = ResourceViewModel(widget.service);
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _addToTasks(Resource resource) async {
    final title = resource.title.trim();
    final truncatedTitle = title.length > 80 ? title.substring(0, 80) : title;
    final task = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: truncatedTitle,
    );
    final messenger = ScaffoldMessenger.of(context);

    try {
      await _taskRepository.add(task);
      if (!mounted) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Ressource ajoutée à mes tâches')),
      );
    } catch (_) {
      if (!mounted) return;
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Impossible d’ajouter la ressource aux tâches.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TP7 · Ressources distantes',
          style: AppText.heading,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: false,
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh),
            onPressed: _viewModel.load,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListenableBuilder(
              listenable: _viewModel,
              builder: (context, child) => _buildBody(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    const padding = EdgeInsets.all(AppSpacing.lg);

    return switch (_viewModel.status) {
      ResourceStatus.loading => ListView(
        padding: padding,
        children: [
          Semantics(
            label: 'Chargement des ressources en cours',
            child: Column(
              children: [
                SkeletonBox(height: 72),
                SizedBox(height: AppSpacing.sm),
                SkeletonBox(height: 72),
                SizedBox(height: AppSpacing.sm),
                SkeletonBox(height: 72),
              ],
            ),
          ),
        ],
      ),
      ResourceStatus.success => RefreshIndicator(
        onRefresh: _viewModel.load,
        child: ListView.builder(
          padding: padding,
          itemCount: _viewModel.resources.length,
          itemBuilder: (context, index) {
            final resource = _viewModel.resources[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  border: Border.all(color: AppColors.outline),
                ),
                child: ListTile(
                  minVerticalPadding: AppSpacing.md,
                  leading: const Icon(
                    Icons.article_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    resource.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.title,
                  ),
                  trailing: IconButton(
                    tooltip: 'Ajouter à mes tâches',
                    icon: const Icon(Icons.add),
                    onPressed: () => _addToTasks(resource),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      ResourceStatus.empty => ListView(
        padding: padding,
        children: [
          EmptyState(
            onAction: _viewModel.load,
            title: 'Aucune ressource disponible',
            message: 'Le serveur n’a retourné aucune ressource.',
            actionLabel: 'Réessayer',
            actionIcon: Icons.refresh,
          ),
        ],
      ),
      ResourceStatus.error => ListView(
        padding: padding,
        children: [
          EmptyState(
            onAction: _viewModel.load,
            title: 'Impossible de charger les ressources',
            icon: Icons.error_outline,
            message:
                _viewModel.errorMessage ?? 'Une erreur inconnue est survenue.',
            actionLabel: 'Réessayer',
            actionIcon: Icons.refresh,
          ),
        ],
      ),
    };
  }
}
