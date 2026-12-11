import 'package:material_ui/material_ui.dart';

import '../services/resource_service.dart';
import '../theme/app_theme.dart';
import '../viewmodels/resource_view_model.dart';
import '../widgets/empty_state.dart';
import '../widgets/skeleton_box.dart';

class ResourcesView extends StatefulWidget {
  const ResourcesView({super.key, required this.service});

  final ResourceService service;

  @override
  State<ResourcesView> createState() => _ResourcesViewState();
}

class _ResourcesViewState extends State<ResourcesView> {
  late final ResourceViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ResourceViewModel(widget.service);
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TP7 · Ressources distantes', style: AppText.heading),
        centerTitle: false,
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh),
            onPressed: _viewModel.load,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListenableBuilder(
              listenable: _viewModel,
              builder: (context, child) => _buildBody(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    const padding = EdgeInsets.all(AppSpacing.lg);

    return switch (_viewModel.status) {
      ResourceStatus.loading => ListView(
        padding: padding,
        children: [
          Semantics(
            label: 'Chargement des ressources en cours',
            child: Column(
              children: [
                SkeletonBox(height: 72),
                SizedBox(height: AppSpacing.sm),
                SkeletonBox(height: 72),
                SizedBox(height: AppSpacing.sm),
                SkeletonBox(height: 72),
              ],
            ),
          ),
        ],
      ),
      ResourceStatus.success => ListView.builder(
        padding: padding,
        itemCount: _viewModel.resources.length,
        itemBuilder: (context, index) {
          final resource = _viewModel.resources[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.card),
                border: Border.all(color: AppColors.outline),
              ),
              child: ListTile(
                minVerticalPadding: AppSpacing.md,
                leading: const Icon(
                  Icons.article_outlined,
                  color: AppColors.primary,
                ),
                title: Text(
                  resource.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.title,
                ),
              ),
            ),
          );
        },
      ),
      ResourceStatus.empty => ListView(
        padding: padding,
        children: [
          EmptyState(
            onAction: _viewModel.load,
            title: 'Aucune ressource disponible',
            message: 'Le serveur n’a retourné aucune ressource.',
            actionLabel: 'Réessayer',
            actionIcon: Icons.refresh,
          ),
        ],
      ),
      ResourceStatus.error => ListView(
        padding: padding,
        children: [
          EmptyState(
            onAction: _viewModel.load,
            title: 'Impossible de charger les ressources',
            icon: Icons.error_outline,
            message:
                _viewModel.errorMessage ?? 'Une erreur inconnue est survenue.',
            actionLabel: 'Réessayer',
            actionIcon: Icons.refresh,
          ),
        ],
      ),
    };
  }
}
