import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/progress_card.dart';
import '../widgets/task_card.dart';

class RobustnessLabView extends StatefulWidget {
  const RobustnessLabView({super.key});

  @override
  State<RobustnessLabView> createState() => _RobustnessLabViewState();
}

class _RobustnessLabViewState extends State<RobustnessLabView> {
  double _textScale = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TP8 · Robustesse et diagnostic',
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
                Text(
                  'Aperçu texte agrandi : ${(_textScale * 100).round()} %',
                  style: AppText.heading,
                ),
                const SizedBox(height: AppSpacing.md),
                Slider(
                  value: _textScale,
                  min: 1,
                  max: 2,
                  divisions: 4,
                  label: '${(_textScale * 100).round()} %',
                  onChanged: (value) => setState(() => _textScale = value),
                ),
                MediaQuery(
                  data: MediaQuery.of(context)
                      .copyWith(textScaler: TextScaler.linear(_textScale)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TaskCard(
                        task: const Task(
                          id: 'lab',
                          title: 'Tâche d’exemple pour le labo',
                          done: true,
                        ),
                        onToggle: () {},
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const ProgressCard(done: 1, total: 2),
                      const SizedBox(height: AppSpacing.lg),
                      EmptyState(
                        onAction: _noop,
                        title: 'Aperçu de l’état vide',
                        message:
                            'Cette carte reste lisible lors du grossissement.',
                        actionLabel: 'Action exemple',
                        actionIcon: Icons.visibility_outlined,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                const Text('Performance', style: AppText.heading),
                const SizedBox(height: AppSpacing.md),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const _FiveThousandTasksPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.speed_outlined),
                  label: const Text('Ouvrir une liste de 5 000 tâches'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void _noop() {}

class _FiveThousandTasksPage extends StatelessWidget {
  const _FiveThousandTasksPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Liste de 5 000 tâches',
          style: AppText.heading,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text(
                'Mesure avec DevTools en mode profile',
                style: AppText.body,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 5000,
                itemBuilder: (context, index) {
                  final task = Task(
                    id: '$index',
                    title: 'Tâche n° ${index + 1}',
                  );
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.sm,
                    ),
                    child: TaskCard(
                      key: ValueKey(task.id),
                      task: task,
                      onToggle: () {},
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
