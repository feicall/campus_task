import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SkeletonBox extends StatelessWidget {
  const SkeletonBox({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.skeleton,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
    );
  }
}
