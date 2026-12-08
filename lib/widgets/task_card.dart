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

    return AnimatedContainer(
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
        child: ListTile(
          onTap: onToggle,
          shape: RoundedRectangleBorder(borderRadius: radius),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          minVerticalPadding: AppSpacing.md,
          title: Text(
            task.title,
            style: AppText.title.copyWith(
              decoration: done ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Text(
            done ? 'Terminée' : 'À faire',
            style: AppText.body,
          ),
          trailing: Icon(
            done ? Icons.check_circle : Icons.radio_button_unchecked,
            color: done ? AppColors.primary : AppColors.muted,
            size: 28,
          ),
        ),
      ),
    );
  }
}