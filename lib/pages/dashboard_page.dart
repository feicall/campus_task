import 'package:material_ui/material_ui.dart';
import '../data/fake_tasks.dart';
import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/progress_card.dart';
import '../widgets/skeleton_box.dart';
import '../widgets/task_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // null = chargement en cours. C'est l'ÉTAT : on le change, Flutter redessine.
  List<Task>? _tasks;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await loadTasks(); // Future.delayed du TP2
    if (!mounted) return;
    setState(() => _tasks = List<Task>.of(loaded));
  }

  void _toggle(int index) {
    setState(() {
      final copy = List<Task>.of(_tasks!);
      copy[index] = copy[index].toggle(); // toggle() crée un NOUVEL objet
      _tasks = copy;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _tasks;
    final done = tasks?.where((t) => t.done).length ?? 0;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                const Text('CAMPUSTASK', style: AppText.eyebrow),
                const SizedBox(height: AppSpacing.sm),
                Semantics(
                  header: true,
                  child: const Text(
                    'Ta journée\nd’étude',
                    style: AppText.display,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (tasks == null)
                  Semantics(
                    label: 'Chargement des tâches en cours',
                    child: Column(
                      children: [
                        SkeletonBox(height: 116),
                        SizedBox(height: AppSpacing.lg),
                        SkeletonBox(height: 64),
                        SizedBox(height: AppSpacing.sm),
                        SkeletonBox(height: 64),
                        SizedBox(height: AppSpacing.sm),
                        SkeletonBox(height: 64),
                      ],
                    ),
                  )
                else ...[
                  ProgressCard(done: done, total: tasks.length),
                  const SizedBox(height: AppSpacing.lg),
                  Semantics(
                    header: true,
                    child: const Text('Mes tâches', style: AppText.heading),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  for (var i = 0; i < tasks.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: TaskCard(
                        task: tasks[i],
                        onToggle: () => _toggle(i),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}