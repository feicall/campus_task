import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../pages/add_task_page.dart';
import '../repositories/task_repository.dart';

import '../theme/app_theme.dart';
import '../viewmodels/task_view_model.dart';
import '../widgets/empty_state.dart';
import '../widgets/progress_card.dart';
import '../widgets/skeleton_box.dart';
import '../widgets/task_card.dart';

class TaskListView extends StatefulWidget {
  const TaskListView({
    super.key,
    this.repository,
    this.title = 'TP5 · MVVM et ViewModel',
    this.onOpenResources,
  });

  final TaskRepository? repository;
  final String title;
  final VoidCallback? onOpenResources;

  @override
  State<TaskListView> createState() => _TaskListViewState();
}

class _TaskListViewState extends State<TaskListView> {
  late final TaskViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = TaskViewModel(widget.repository ?? InMemoryTaskRepository());
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _openAddTask() async {
    final title = await Navigator.of(context)
        .push<String>(MaterialPageRoute(builder: (_) => const AddTaskPage()));
    if (!mounted || title == null) return;
    final saved = await _viewModel.add(title);
    if (!mounted || saved) return;
    _showError();
  }

  void _showError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_viewModel.errorMessage ?? 'La modification a échoué.'),
      ),
    );
  }

  Future<void> _restoreTask(Task task) async {
    final restored = await _viewModel.restore(task);
    if (!mounted || restored) return;
    _showError();
  }

  Future<void> _confirmClear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vider la liste ?'),
        content: const Text(
          'Toutes les tâches seront supprimées définitivement.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    final cleared = await _viewModel.clear();
    if (!mounted || cleared) return;
    _showError();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: AppText.heading,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: false,
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        actions: [
          if (widget.onOpenResources != null)
            IconButton(
              tooltip: 'Ressources',
              icon: const Icon(Icons.library_books_outlined),
              onPressed: widget.onOpenResources,
            ),
          IconButton(
            tooltip: 'Recharger les tâches',
            icon: const Icon(Icons.refresh),
            onPressed: _viewModel.load,
          ),
          IconButton(
            tooltip: 'Vider la liste (démo)',
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: _confirmClear,
          ),
        ],
      ),
      floatingActionButton: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, child) => FloatingActionButton.extended(
          onPressed: _viewModel.isLoading ? null : _openAddTask,
          tooltip: 'Ajouter une tâche',
          icon: const Icon(Icons.add),
          label: const Text('Ajouter'),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
        ),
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
    const padding = EdgeInsets.fromLTRB(
      AppSpacing.lg,
      AppSpacing.lg,
      AppSpacing.lg,
      96,
    );
    if (_viewModel.isLoading) return const _LoadingView();
    if (_viewModel.hasLoadFailed) {
      return ListView(
        padding: padding,
        children: [
          const _PageTitle(),
          EmptyState(
            onAction: () => _viewModel.load(),
            message:
                _viewModel.errorMessage ?? 'Impossible de charger les tâches.',
            actionLabel: 'Réessayer',
            actionIcon: Icons.refresh,
          ),
        ],
      );
    }

    final tasks = _viewModel.visibleTasks;
    if (tasks.isEmpty && _viewModel.tasks.isEmpty) {
      return ListView(
        padding: padding,
        children: [
          const _PageTitle(),
          EmptyState(
            onAction: _openAddTask,
            message:
                'Ta liste est vide. Ajoute ta première tâche pour commencer.',
            actionLabel: 'Ajouter une tâche',
            actionIcon: Icons.add,
          ),
        ],
      );
    }

    if (tasks.isEmpty) {
      return ListView(
        padding: padding,
        children: [
          const _PageTitle(),
          ProgressCard(
            done: _viewModel.doneCount,
            total: _viewModel.totalCount,
          ),
          const SizedBox(height: AppSpacing.lg),
          _TaskFilters(
            filter: _viewModel.filter,
            onFilterChanged: _viewModel.setFilter,
          ),
          EmptyState(
            onAction: _openAddTask,
            message: _viewModel.filter == TaskFilter.done
                ? 'Aucune tâche terminée.'
                : 'Aucune tâche à faire.',
            actionLabel: 'Ajouter une tâche',
            actionIcon: Icons.add,
          ),
        ],
      );
    }

    return ListView.builder(
      padding: padding,
      itemCount: tasks.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PageTitle(),
              ProgressCard(
                done: _viewModel.doneCount,
                total: _viewModel.totalCount,
              ),
              const SizedBox(height: AppSpacing.lg),
              _TaskFilters(
                filter: _viewModel.filter,
                onFilterChanged: _viewModel.setFilter,
              ),
              const SizedBox(height: AppSpacing.lg),
              Semantics(
                header: true,
                child: const Text('Mes tâches', style: AppText.heading),
              ),
              const Text(
                'Glisse une tâche vers la gauche pour la supprimer',
                style: AppText.body,
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          );
        }
        final task = tasks[index - 1];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Dismissible(
            key: ValueKey(task.id),
            direction: DismissDirection.endToStart,
            background: const SizedBox.shrink(),
            secondaryBackground: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.doneBg,
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.delete_outline, color: AppColors.primary),
                  SizedBox(width: AppSpacing.sm),
                  Text('Supprimer', style: AppText.label),
                ],
              ),
            ),
            onDismissed: (_) async {
              final messenger = ScaffoldMessenger.of(context);
              final removed = await _viewModel.remove(task.id);
              if (!mounted) return;
              if (!removed) {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      _viewModel.errorMessage ??
                          'Impossible de supprimer la tâche.',
                    ),
                  ),
                );
                return;
              }
              messenger.showSnackBar(
                SnackBar(
                  content: const Text('Tâche supprimée'),
                  action: SnackBarAction(
                    label: 'Annuler',
                    onPressed: () => _restoreTask(task),
                  ),
                ),
              );
            },
            child: TaskCard(
              key: ValueKey(task.id),
              task: task,
              onToggle: () async {
                final toggled = await _viewModel.toggle(task.id);
                if (!mounted || toggled) return;
                _showError();
              },
            ),
          ),
        );
      },
    );
  }
}

class _TaskFilters extends StatelessWidget {
  const _TaskFilters({required this.filter, required this.onFilterChanged});

  final TaskFilter filter;
  final ValueChanged<TaskFilter> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        ChoiceChip(
          label: const Text('Toutes'),
          selected: filter == TaskFilter.all,
          onSelected: (_) => onFilterChanged(TaskFilter.all),
        ),
        ChoiceChip(
          label: const Text('À faire'),
          selected: filter == TaskFilter.todo,
          onSelected: (_) => onFilterChanged(TaskFilter.todo),
        ),
        ChoiceChip(
          label: const Text('Terminées'),
          selected: filter == TaskFilter.done,
          onSelected: (_) => onFilterChanged(TaskFilter.done),
        ),
      ],
    );
  }
}

class _PageTitle extends StatelessWidget {
  const _PageTitle();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: const Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.lg),
        child: Text('Ta journée\nd’étude', style: AppText.display),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        const _PageTitle(),
        Semantics(
          label: 'Chargement des tâches en cours',
          child: const Column(
            children: [
              SkeletonBox(height: 116),
              SizedBox(height: AppSpacing.lg),
              SkeletonBox(height: 72),
              SizedBox(height: AppSpacing.sm),
              SkeletonBox(height: 72),
              SizedBox(height: AppSpacing.sm),
              SkeletonBox(height: 72),
            ],
          ),
        ),
      ],
    );
  }
}
