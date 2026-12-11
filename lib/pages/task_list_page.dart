import 'package:material_ui/material_ui.dart';

import '../data/fake_tasks.dart';
import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/progress_card.dart';
import '../widgets/skeleton_box.dart';
import '../widgets/task_card.dart';
import 'add_task_page.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  List<Task>? _tasks; // null = chargement
  int _nextId = 4; // compteur local stable (prototype en mémoire)
  int _loadId = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final id = ++_loadId;
    final loaded = await loadTasks();
    if (!mounted || id != _loadId) return;
    setState(() {
      _tasks = List<Task>.of(loaded);
      _nextId = loaded.length + 1;
    });
  }

  void _reload() {
    setState(() => _tasks = null);
    _load();
  }

  void _clear() {
    _loadId++;
    setState(() => _tasks = <Task>[]);
  }

  // Diapo 23 : on retrouve la tâche par son ID, on produit une nouvelle liste.
  void toggleTask(String id) {
    setState(() {
      _tasks = _tasks!.map((task) {
        return task.id == id ? task.toggle() : task;
      }).toList();
    });
  }

  // Diapo 24 : push renvoie le titre saisi, ou null si annulation.
  Future<void> _openAddTask() async {
    final title = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const AddTaskPage()),
    );
    if (!mounted || title == null) return;
    setState(() {
      _tasks = [
        ...?_tasks,
        Task(id: '${_nextId++}', title: title),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final loading = _tasks == null;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TP4 · Saisie et navigation',
          style: AppText.heading,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: false,
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: 'Recharger les tâches',
            icon: const Icon(Icons.refresh),
            onPressed: _reload,
          ),
          IconButton(
            tooltip: 'Vider la liste (démo)',
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: _clear,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: loading ? null : _openAddTask,
        tooltip: 'Ajouter une tâche',
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: _buildBody(),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final tasks = _tasks;
    const padding = EdgeInsets.fromLTRB(
      AppSpacing.lg,
      AppSpacing.lg,
      AppSpacing.lg,
      96, // place pour le bouton flottant
    );

    if (tasks == null) return const _LoadingView();

    if (tasks.isEmpty) {
      return ListView(
        padding: padding,
        children: [
          const _PageTitle(),
          EmptyState(
            onAction: _openAddTask,
            message: 'Ta liste est vide. Ajoute ta première tâche pour commencer.',
            actionLabel: 'Ajouter une tâche',
            actionIcon: Icons.add,
          ),
        ],
      );
    }

    final done = tasks.where((t) => t.done).length;
    return ListView.builder(
      padding: padding,
      itemCount: tasks.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PageTitle(),
              ProgressCard(done: done, total: tasks.length),
              const SizedBox(height: AppSpacing.lg),
              Semantics(
                header: true,
                child: const Text('Mes tâches', style: AppText.heading),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          );
        }
        final task = tasks[index - 1];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: TaskCard(
            key: ValueKey(task.id),
            task: task,
            onToggle: () => toggleTask(task.id),
          ),
        );
      },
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