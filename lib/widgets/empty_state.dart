import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.onAction,
    this.message =
        'Ta liste est vide. Quand tu pourras ajouter des tâches, '
        'elles apparaîtront ici.',
    this.actionLabel = 'Recharger les exemples',
    this.actionIcon = Icons.refresh,
  });

  final VoidCallback onAction;
  final String message;
  final String actionLabel;
  final IconData actionIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(
              color: AppColors.doneBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.task_alt,
              size: 48,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text(
            'Aucune tâche pour le moment',
            textAlign: TextAlign.center,
            style: AppText.heading,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(message, textAlign: TextAlign.center, style: AppText.body),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: onAction,
            icon: Icon(actionIcon),
            label: Text(actionLabel),
          ),
        ],
      ),
    );
  }
}
