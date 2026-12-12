# Résultats Atelier 9

## Environnement

```text
Flutter 3.50.2 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 7ba05ddf9b (7 days ago) • 2026-12-04 15:16:04 -0800
Engine • hash 30b324ad2b91dcbebcffcb12b29235730e06170e (revision 243fd89367) (8 days ago) • 2026-12-02 22:13:26.000Z
Tools • Dart 3.14.2 • DevTools 2.61.0
```

## Commandes exécutées

- `dart format .`
- `flutter analyze`
- `flutter test`
- Build de livraison non exécuté : l'utilisateur doit lancer lui-même la compilation release.

## Résultats des tests

`flutter test` affiche : **24 tests réussis**.

Les suites couvrent les modèles, les ViewModels, `TaskListView`, `AddTaskPage` et `ResourcesView`, avec des fakes sans SQLite ni réseau.

## Résultat du build

À COMPLÉTER APRÈS COMPILATION

Chemin attendu : `build/app/outputs/flutter-apk/app-release.apk`

## Limites

- La version Android utilise la signature de débogage et n'est pas prête pour une publication sur le Play Store.
- Le test d'intégration n'a pas été ajouté : il est optionnel et n'a pas été jugé assez stable dans le périmètre actuel.
- Les tests unitaires et widgets ne prouvent pas à eux seuls l'absence de bugs; ils ne remplacent ni les tests sur appareil réel, ni la validation réseau, paysage, police maximale ou périphérique.
