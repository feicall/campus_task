import 'package:material_ui/material_ui.dart';

import '../data/fake_tasks.dart';
import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/progress_card.dart';
import '../widgets/skeleton_box.dart';

// TP2 conservé : modèle Task, toggle(), Future.delayed.
class Tp2Page extends StatefulWidget {
  const Tp2Page({super.key});

  @override
  State<Tp2Page> createState() => _Tp2PageState();
}

class _Tp2PageState extends State<Tp2Page> {
  List<Task>? _tasks;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await loadTasks();
    if (!mounted) return;
    setState(() => _tasks = List<Task>.of(loaded));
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
    final tasks = _tasks;
    final done = tasks?.where((t) => t.done).length ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TP2 · Modèle Task',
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
                    child: const Column(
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
                      child: _ChipTaskCard(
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

// Carte du TP2 : statut sous forme de pastille à droite.
class _ChipTaskCard extends StatelessWidget {
  const _ChipTaskCard({required this.task, required this.onToggle});
  final Task task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final done = task.done;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final radius = BorderRadius.circular(AppRadius.card);

    return Semantics(
      button: true,
      excludeSemantics: true,
      label:
          '${task.title}, ${done ? 'terminée' : 'à faire'}. '
          'Appuyer pour changer l’état.',
      onTap: onToggle,
      child: AnimatedContainer(
        duration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: done ? AppColors.doneBg : AppColors.surface,
          borderRadius: radius,
          border: Border.all(color: AppColors.outline),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onToggle,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 64),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Icon(
                      done ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: done ? AppColors.primary : AppColors.muted,
                      size: 28,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        task.title,
                        style: AppText.title.copyWith(
                          decoration: done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(child: _StatusChip(done: done)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.done});
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: done ? const Color(0xFFCFE6DE) : AppColors.background,
        borderRadius: BorderRadius.circular(AppRadius.chip),
        border: Border.all(color: AppColors.outline),
      ),
      child: Text(
        done ? 'Terminée' : 'À faire',
        style: AppText.label.copyWith(
          color: done ? AppColors.primary : AppColors.muted,
        ),
      ),
    );
  }
}
