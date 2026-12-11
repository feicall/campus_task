import 'package:material_ui/material_ui.dart';

import '../data/fake_tasks.dart';
import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/progress_card.dart';
import '../widgets/skeleton_box.dart';
import '../widgets/task_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // null = chargement, liste vide = état vide, sinon = liste de tâches.
  List<Task>? _tasks;
  int _loadId = 0; // évite qu'un vieux chargement écrase un état plus récent

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final id = ++_loadId;
    final loaded = await loadTasks();
    if (!mounted || id != _loadId) return;
    setState(() => _tasks = List<Task>.of(loaded));
  }

  void _reload() {
    setState(() => _tasks = null);
    _load();
  }

  void _clear() {
    _loadId++;
    setState(() => _tasks = <Task>[]);
  }

  void _toggle(int index) {
    setState(() {
      final copy = List<Task>.of(_tasks!);
      copy[index] = copy[index].toggle();
      _tasks = copy;
    });
  }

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

    // 1. Chargement
    if (tasks == null) return const _LoadingView();

    // 2. Liste vide
    if (tasks.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          const _PageTitle(),
          EmptyState(onAction: _reload),
        ],
      );
    }

    // 3. Liste de tâches
    final done = tasks.where((t) => t.done).length;
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: tasks.length + 1, // +1 pour l'en-tête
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
        final i = index - 1;
        final task = tasks[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: TaskCard(
            key: ValueKey(task.id),
            task: task,
            onToggle: () => _toggle(i),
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
