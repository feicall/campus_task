# Checklist Atelier 8

Absence de crash observé n'est pas une preuve d'absence de bugs.

| Test | Comment le faire | Résultat attendu | Résultat observé (laisser vide) | Correction apportée |
|---|---|---|---|---|
| Saisie vide | Ouvrir l'ajout d'une tâche et valider sans texte | Message « Titre obligatoire » |  | Validation trimmée dans `add_task_page.dart` |
| Saisie composée d'espaces | Saisir uniquement des espaces puis valider | Message « Titre obligatoire » |  | `trim()` utilisé avant validation |
| Saisie trop courte | Saisir 1 ou 2 caractères puis valider | Message « Titre trop court (3 caractères minimum) » |  | Validation distincte avec longueur minimale |
| Limite 80 caractères | Saisir exactement puis plus de 80 caractères | Saisie limitée à 80 caractères |  | `maxLength: 80` conservé |
| Espaces internes multiples | Saisir plusieurs espaces entre des mots | Les espaces sont enregistrés comme un seul |  | `RegExp(r'\s+')` appliqué avant `pop` et `onSaved` |
| Réseau absent | Désactiver le réseau puis ouvrir TP7 | Message réseau compréhensible et bouton Réessayer |  | Gestion `http.ClientException` dans le ViewModel |
| Liste vide TP5 | Vider la liste ou lancer le filtre sans résultat | EmptyState adapté et action utile |  | États déjà fournis par TP5; `EmptyState` conservé |
| Liste vide TP6 | Supprimer toutes les tâches SQLite | EmptyState sans plantage |  | Suppression et réaffichage gérés par Repository/ViewModel |
| Texte agrandi dans le labo | Déplacer le curseur de 1,00 à 2,00 | Aucun contrôle essentiel masqué |  | Aperçu sous `TextScaler.linear` |
| Police maximale téléphone | Activer la police maximale dans les réglages Android | Les écrans restent défilables et lisibles |  | AppBar réduite à une ligne avec ellipsis; `ListView`/`Wrap` conservés |
| Contraste | Exécuter `dart run tool/contrast_check.dart` | Tous les couples texte/fond passent à au moins 4,5:1 |  | Aucun token changé si tous les couples passent |
| Défilement | Tourner en paysage et utiliser un petit écran | Aucun débordement bloquant |  | ListView, Wrap et Expanded/Flexible utilisés |
| Permissions | Inspecter les trois manifestes Android | INTERNET uniquement dans main, debug et profile |  | Permission main ajoutée; aucune autorisation sensible supplémentaire |
| Secrets | Chercher API key, secret, token, password, bearer et vérifier `.gitignore` | Aucun secret trouvé |  | `local.properties`, `key.properties` et `*.jks` ignorés |
| Performance 5000 tâches | Ouvrir le labo puis DevTools en mode profile | ListView sans freeze anormal et mesure possible |  | Page mémoire dédiée avec `ListView.builder` |

## Corrections documentées

- **Saisie** : validation séparée entre titre vide et titre inférieur à trois caractères; normalisation des espaces internes.
- **Texte agrandi** : titres d'AppBar limités à une ligne avec ellipsis; rangées de filtres déjà adaptatives; `Flexible` ajouté au statut du TP2.
- **Écrans défilables** : les vues restent basées sur `ListView`/`SafeArea`/`ConstrainedBox`, évitant des hauteurs fixes bloquantes.
- **Contraste** : valeurs extraites sans modification tant que les rapports restent à 4,5:1 ou plus.
- **Permissions** : seul `INTERNET` est déclaré pour TP7; les manifestes debug/profile ne déclarent que cet accès technique de développement.
- **Secrets** : aucune correspondance de secret détectée; règles d'ignorance ajoutées pour les fichiers Android sensibles.
- **Diagnostic** : laboratoire avec TextScaler, aperçu des widgets principaux et liste lazy de 5000 éléments.
