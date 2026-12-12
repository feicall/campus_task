# CampusTask

CampusTask est une application mobile Flutter de suivi de tâches et de consultation de ressources. Le projet rassemble les ateliers TP2 à TP9 dans un unique dépôt Android/Web.

## Fonctionnalités

- Ajouter une tâche avec validation du titre.
- Refuser les titres vides, les espaces seuls et les titres de moins de trois caractères.
- Normaliser les espaces multiples internes.
- Limiter les titres à 80 caractères.
- Marquer une tâche comme terminée ou à faire.
- Filtrer les tâches entre Toutes, À faire et Terminées.
- Conserver les tâches avec SQLite sur Android.
- Conserver une variante mémoire pour les ateliers TP5.
- Consulter jusqu'à 20 ressources JSON depuis JSONPlaceholder.
- Gérer les états chargement, liste vide, succès et erreur.
- Actualiser les ressources avec HTTP et timeout.
- Naviguer depuis l'application finale vers les ressources.
- Prendre en charge les textes agrandis, les ellipses d'AppBar, les boutons tactiles et les états lisibles.

## Architecture

```text
View -> ViewModel -> Repository -> Service
  |         |             |            |
  |         |             |            +-- SQLite ou accès HTTP
  |         |             +-- Contrat et implémentations mémoire/SQLite
  |         +-- État, commandes et notifications ChangeNotifier
  +-- Widgets, navigation et actions utilisateur
```

- `View` : affiche l'état et délègue les commandes au ViewModel.
- `ViewModel` : porte les règles d'état, les erreurs, les filtres et protège les chargements périmés.
- `Repository` : découple les tâches SQLite ou mémoire du reste de l'application.
- `Service` : encapsule SQLite, JSON/HTTP ou les données locales hors connexion.

### Organisation de `lib/`

- `lib/models/` : classes immuables `Task` et `Resource`.
- `lib/data/` : génération des tâches d'exemple.
- `lib/pages/` : écrans historiques TP2 à TP4.
- `lib/views/` : écrans MVVM, Ressources et laboratoire TP8.
- `lib/viewmodels/` : `TaskViewModel` et `ResourceViewModel`.
- `lib/repositories/` : interface `TaskRepository` et implémentations mémoire/SQLite.
- `lib/services/` : ouverture SQLite et récupération HTTP des ressources.
- `lib/widgets/` : cartes, progression, chargement et état vide partagés.
- `lib/theme/` : couleurs, espacements, rayons et styles.

## Environnement

Sortie réelle de `flutter --version` :

```text
Flutter 3.50.2 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 7ba05ddf9b (7 days ago) • 2026-12-04 15:16:04 -0800
Engine • hash 30b324ad2b91dcbebcffcb12b29235730e06170e (revision 243fd89367) (8 days ago) • 2026-12-02 22:13:26.000Z
Tools • Dart 3.14.2 • DevTools 2.61.0
```

Flutter 3.50 impose l'import partagé `package:material_ui/material_ui.dart` pour les widgets Material du projet.

Android contient une configuration Gradle propre à la machine de développement :

```properties
org.gradle.java.home=C:\\Program Files\\Android\\Android Studio\\jbr
```

Cette ligne peut devoir être adaptée sur un autre poste.

## Installation et lancement

```powershell
flutter pub get
flutter devices
flutter run -d <identifiant>
```

Pendant `flutter run`, les touches utiles sont `r` pour un hot reload, `R` pour un hot restart et `q` pour quitter.

## Tests

La suite réelle contient 24 tests réussis avec `flutter test`. Ils couvrent :

- l'immuabilité et les bascules de `Task`;
- la validation JSON de `Resource`;
- les chargements, ajouts, bascules, vidages et filtres du `TaskViewModel`;
- les états du `ResourceViewModel`;
- les écrans réels `TaskListView`, `AddTaskPage` et `ResourcesView`;
- les fakes mémoire, sans SQLite ni réseau.

Le test d'intégration n'est pas présent dans le dépôt.

## Build Android

Pour produire soi-même une APK de démonstration :

```powershell
flutter build apk --release
```

Le chemin prévu est `build/app/outputs/flutter-apk/app-release.apk`. Cette APK doit être installée sur Android à partir du téléphone ou avec `adb install`.

La compilation release n'a pas été exécutée dans les ateliers précédents. L'APK peut être renseignée en signature de débogage pour une démonstration, mais elle ne convient pas à une publication. Une signature de production doit être créée séparément.

## Ateliers TP1 à TP10

| Atelier | Réalisation | Écran du hub | Fichiers principaux |
|---|---|---|---|
| TP1 | Initialisation du projet Flutter et préparation des versions et outils | Aucun fichier propre de TP1 | `pubspec.yaml`, `lib/main.dart`, `README.md` |
| TP2 | Modèle `Task`, méthode immuable `toggle()` et chargement simulé | TP2 · Modèle Task | `lib/models/task.dart`, `lib/pages/tp2_page.dart` |
| TP3 | Écran de liste, progression, état de chargement et état vide | TP3 · Écran de liste | `lib/pages/dashboard_page.dart`, `lib/widgets/` |
| TP4 | Saisie, navigation et ajout de tâches en mémoire | TP4 · Saisie et navigation | `lib/pages/task_list_page.dart`, `lib/pages/add_task_page.dart` |
| TP5 | MVVM avec `ChangeNotifier`, filtres Toutes/À faire/Terminées | TP5 · MVVM et ViewModel | `lib/viewmodels/task_view_model.dart`, `lib/views/task_list_view.dart` |
| TP6 | Persistance SQLite, Repository mémoire/SQLite et corrections asynchrones | TP6 · Persistance SQLite | `lib/services/database_service.dart`, `lib/repositories/task_repository.dart` |
| TP7 | Ressources HTTP/JSON, timeout, validation et alternative locale | TP7 · Ressources distantes | `lib/models/resource.dart`, `lib/services/resource_service.dart`, `lib/views/resources_view.dart` |
| TP8 | Robustesse, accessibilité, contraste, secrets et laboratoire 5000 tâches | TP8 · Robustesse et diagnostic | `lib/views/robustness_lab_view.dart`, `tool/contrast_check.dart`, `docs/TP8_checklist.md` |
| TP9 | Tests unitaires, widgets, analyse et livrables de résultats | Application finale / aucun atelier TP9 dédié | `test/`, `docs/TP9_resultats.md` |
| TP10 | Application finale dans le hub et documentation reproductible | CampusTask · Application finale | `lib/pages/hub_page.dart`, `lib/views/task_list_view.dart`, `README.md` |

## Scénario de démonstration de 5 minutes

1. Ouvrir **CampusTask · Application finale** depuis le hub.
2. Ajouter une tâche valide contenant plusieurs espaces.
3. Ajouter une tâche vide ou trop courte pour montrer la validation.
4. Terminer la tâche ajoutée et tester les filtres.
5. Fermer complètement l'application, puis la rouvrir.
6. Vérifier que la tâche terminée reste présente grâce à SQLite.
7. Ouvrir Ressources depuis l'AppBar.
8. Observer le chargement, puis le succès avec le réseau.
9. Désactiver le réseau ou utiliser une perte de connexion pour observer l'état d'erreur et Réessayer.
10. Terminer avec `flutter test` pour montrer les 24 tests réussis.

## Choix techniques justifiés

- `ChangeNotifier` fournit une notification simple à la `View` sans ajouter une dépendance d'état externe.
- `TaskRepository` sépare les règles de persistance et permet les deux implémentations mémoire/SQLite.
- Les identifiants persistés utilisent `DateTime.now().microsecondsSinceEpoch.toString()` plutôt qu'un compteur volatile.
- `update` est utilisé pour modifier une tâche sans remplacer sa ligne ni modifier l'ordre SQLite.
- HTTP utilise un timeout de 10 secondes, un contrôle HTTP 200 et une validation JSON avant construction des objets.
- Les opérations asynchrones sont protégées contre les chargements périmés et la destruction du ViewModel.

## Limites

- L'application n'intègre ni authentification ni compte utilisateur.
- Il n'y a aucune synchronisation distante des tâches.
- `sqflite` n'est pas utilisé sur Chrome comme base persistante.
- JSONPlaceholder est une API publique de test et sa disponibilité peut varier.
- Aucun test d'intégration automatisé n'est actuellement présent.
- Les tests ne prouvent pas l'absence de tous les bugs.
- Le dépôt n'est pas préparé pour une publication sur le Play Store.
