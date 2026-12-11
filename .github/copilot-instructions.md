# Règles du projet CampusTask (Flutter)

## Environnement (ne pas deviner, respecter)
- Flutter 3.50.2, Dart 3.14.2. Cible principale : Android (test sur téléphone USB). Chrome en secours.
- **Imports Material : `import 'package:material_ui/material_ui.dart';`** (jamais `package:flutter/material.dart`). `package:flutter/foundation.dart` reste valide pour ChangeNotifier.
- Ajout de paquets uniquement avec `flutter pub add <paquet>` (jamais en éditant pubspec.yaml à la main).
- Interface et textes en français. Pas de withOpacity ; pas de `const` devant `Semantics`.

## Structure actuelle
- `lib/models/task.dart` : `Task(id, title, done)`, immuable, `toggle()`.
- `lib/data/fake_tasks.dart` : `loadTasks()` (attend 2 s).
- `lib/theme/app_theme.dart` : `AppColors`, `AppSpacing`, `AppRadius`, `AppText`, `buildAppTheme()`. **Toujours utiliser ces tokens**, pas de couleurs ni marges en dur.
- `lib/widgets/` : `TaskCard`, `ProgressCard`, `EmptyState(onAction, message, actionLabel, actionIcon)`, `SkeletonBox`.
- `lib/pages/` : pages des TP2 à TP4 (`tp2_page`, `dashboard_page` = TP3, `task_list_page` = TP4, `add_task_page` qui renvoie le titre par `pop`). **Ne pas modifier ni supprimer ces pages.**
- `lib/pages/hub_page.dart` : menu « Mes TP », une carte par atelier. Chaque nouvel atelier y ajoute une carte.
- Architecture cible du cours : `lib/models`, `lib/views`, `lib/viewmodels`, puis repositories/services (S6-S7). Règles métier hors des widgets.

## Façon de travailler
- Garder les TP précédents fonctionnels (aucune régression).
- Style : suivre les exemples du cours (ListView.builder, ListTile, ValueKey, ListenableBuilder...), puis améliorer le design avec les tokens du thème.
- Accessibilité : états dits par texte + icône (pas la couleur seule), cibles tactiles ≥ 48, `tooltip` sur les IconButton.
- À la fin de chaque tâche : lancer `dart format .` et `flutter analyze` (zéro message), puis résumer en 5 lignes les fichiers touchés et le rôle de chaque fonction.
## Couches (à partir du TP6)
- `lib/services/` : accès technique (SQLite). `lib/repositories/` : `TaskRepository` (interface) et ses implémentations. Le ViewModel ne connaît que le Repository.
- `sqflite` ne fonctionne pas sur Chrome : toute erreur d'ouverture de base doit être gérée et affichée, jamais un plantage.
- Identifiants de tâches : jamais de compteur en mémoire pour les données persistées.
## Réseau (à partir du TP7)
- Paquet `http` (`flutter pub add http`). Jamais d'appel réseau dans `build()` : toujours depuis un ViewModel (`load()`).
- Toujours : délai maximal (timeout), contrôle du code HTTP avant de décoder, messages d'erreur compréhensibles en français, bouton « Réessayer ».
- Aucun secret, clé d'API ni jeton dans le code ni dans le dépôt Git.