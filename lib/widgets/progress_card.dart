import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key, required this.done, required this.total});
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final remaining = total - done;
    final value = total == 0 ? 0.0 : done / total;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      label: '$done tâche(s) terminée(s) sur $total, $remaining restante(s)',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 84,
              height: 84,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: value),
                    duration: reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, v, _) => SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: v,
                        strokeWidth: 8,
                        strokeCap: StrokeCap.round,
                        backgroundColor: const Color(0x33FFFFFF),
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                  Text(
                    '$done/$total',
                    style: const TextStyle(
                      color: AppColors.onPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    remaining == 0
                        ? 'Tout est fait !'
                        : '$remaining tâche${remaining > 1 ? 's' : ''} à finir',
                    style: const TextStyle(
                      color: AppColors.onPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  const Text(
                    'Un pas après l’autre, tu avances bien.',
                    style: TextStyle(
                      color: AppColors.onPrimaryMuted,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
