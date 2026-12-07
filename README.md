# Deftere Gimmi

Recueil numérique des **107 cantiques officiels en langue Fulfuldé**, conçu pour fonctionner **100 % hors-ligne** sur Android et iOS.

> Télécharger la version Android stable : **[Deftere-Gimmi-v1.0.0.apk](https://github.com/CodeBertrand/defterer-gimme-be-fulfulde-/releases/latest/download/Deftere-Gimmi-v1.0.0.apk)**

## 01 Aperçu du produit

| Élément | Détail |
| :--- | :--- |
| **Application** | Deftere Gimmi (*Deftere Gimmi Be Fulfulde*) |
| **Version** | `1.0.0` |
| **Contenu** | 107 cantiques en Fulfuldé (couplets et refrains) |
| **Plateformes** | Android & iOS (Flutter) |
| **Connectivité** | 100 % hors-ligne après installation |

## 02 Pourquoi cette application existe

**Le problème** — Au Cameroun et dans la diaspora, les recueils papier en Fulfuldé s'usent vite et ne sont pas toujours disponibles lors des cultes. Sur téléphone, retrouver un cantique est encore plus difficile car les claviers classiques n'affichent pas les lettres glottalisées (`ɓ`, `ɗ`, `ƴ`, `ŋ`).

**L'objectif** — Offrir un recueil de poche fiable et lisible, où chaque cantique s'ouvre en moins de deux secondes sans connexion Internet.

## 03 Fonctionnalités essentielles

- **Catalogue complet hors-ligne** — Les 107 cantiques embarqués dans `assets/data/hymns_fulfulde.json`.
- **Recherche adaptée au Fulfuldé** — Taper `b`, `d`, `y` ou `n` retrouve automatiquement les mots contenant `ɓ`, `ɗ`, `ƴ` et `ŋ` (dans le numéro, le titre ou les paroles).
- **Accès direct par numéro** — Pavé numérique intégré pour ouvrir un chant instantanément.
- **Favoris locaux** — Sauvegarde persistante des cantiques préférés sur l'appareil.
- **Lecture éditoriale** — Mise en page centrée, couplets et refrains distincts, taille du texte ajustable et 3 thèmes (**Clair**, **Sépia**, **Sombre**).

## 04 Architecture et flux de données

    assets/data/hymns_fulfulde.json ─► HymnRepository ─► State (recherche, favoris) ─► UI
                                                            ▲
                                                            └── SharedPreferences (thème, taille)

    defterer-gimme-be-fulfulde-/
    ├── assets/
    │   ├── data/hymns_fulfulde.json    # Base locale des 107 cantiques
    │   └── images/app_icon.png         # Icône officielle de l'application
    ├── docs/
    │   ├── PRD.md                      # Vision produit et besoins utilisateurs
    │   ├── DESIGN_SYSTEM.md            # Palette éditoriale et typographie
    │   └── ARCHITECTURE.md             # Structure technique et flux de données
    ├── lib/
    │   ├── core/                       # Thèmes, typographie et normalisation Fulfuldé
    │   ├── data/                       # Modèle Hymn et lecture du JSON
    │   ├── state/                      # Recherche, favoris et préférences
    │   └── ui/                         # Écrans (Accueil, Lecteur, Réglages) et widgets
    └── test/                           # Tests unitaires et tests d'interface

## 05 Lancer le projet en local

    git clone [https://github.com/CodeBertrand/defterer-gimme-be-fulfulde-.git](https://github.com/CodeBertrand/defterer-gimme-be-fulfulde-.git)
    cd defterer-gimme-be-fulfulde-
    flutter pub get && flutter test && flutter run

## 06 Documentation

- [`docs/PRD.md`](docs/PRD.md) — Contexte, public cible et fonctionnalités
- [`docs/DESIGN_SYSTEM.md`](docs/DESIGN_SYSTEM.md) — Palette, polices et règles visuelles
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — Organisation technique et flux de données

## 07 Auteur

**Bertrand Houtoumtai Boukar** — Développeur Full-Stack & Mobile (Yaoundé, Cameroun)
- GitHub : [@CodeBertrand](https://github.com/CodeBertrand) · LinkedIn : Houtoumtai Boukar Bertrand
- E-mail : hbdev40@gmail.com · Téléphone : +237 692 063 014
