import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  // Champ stable du State (pas recréé dans build) : note de la diapo 25.
  final formKey = GlobalKey<FormState>();
  String title = '';

  void _submit() {
    // validate() avant save(), puis on retourne le titre.
    if (!formKey.currentState!.validate()) return;
    formKey.currentState!.save();
    Navigator.of(context).pop(title.replaceAll(RegExp(r'\s+'), ' ').trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nouvelle tâche',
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Que dois-tu faire ?', style: AppText.display),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      autofocus: true,
                      maxLength: 80,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        labelText: 'Titre de la tâche',
                        hintText: 'Ex. : Réviser le chapitre 3',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final clean = value?.trim() ?? '';
                        if (clean.isEmpty) return 'Titre obligatoire';
                        if (clean.length < 3) {
                          return 'Titre trop court (3 caractères minimum)';
                        }
                        return null;
                      },
                      onSaved: (value) =>
                          title = value!.replaceAll(RegExp(r'\s+'), ' ').trim(),
                      onFieldSubmitted: (_) => _submit(),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FilledButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.check),
                      label: const Text('Ajouter la tâche'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Center(
                      child: TextButton(
                        // pop() sans valeur : le retour vaut null (annulation).
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Annuler'),
                      ),
                    ),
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
