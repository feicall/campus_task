import 'package:material_ui/material_ui.dart';
import '../models/task.dart';
import '../theme/app_theme.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task, required this.onToggle});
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
      label: '${task.title}, ${done ? 'terminée' : 'à faire'}. '
          'Appuyer pour changer l’état.',
      onTap: onToggle,
      child: AnimatedContainer(
        duration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 250),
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
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.md,
                ),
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
                          decoration:
                              done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _StatusChip(done: done),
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

// L'état est dit par une icône ET un texte, pas seulement par la couleur.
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