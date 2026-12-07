# Architecture — Deftere Gimmi

## 01 Flux de données
`assets/data/hymns_fulfulde.json` → `HymnRepository` → `State / Providers` (normalisation Fulfuldé & filtres) ↔ `SharedPreferences` → `UI (Accueil, Lecteur, Réglages)`

## 02 Stack technique
- **Flutter / Dart** : interface multiplateforme Android & iOS.
- **JSON local** : stockage statique des 107 cantiques sans dépendance réseau.
- **shared_preferences** : persistance locale des favoris, du thème et de la taille de police.
- **GitHub Actions** : vérification automatique (`dart format`, `flutter analyze`, `flutter test`).
