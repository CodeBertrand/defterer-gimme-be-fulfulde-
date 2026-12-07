# Product Requirements Document — Deftere Gimmi

## 01 Product Overview
- **Nom** : Deftere Gimmi (*Deftere Gimmi Be Fulfulde*) — Version `1.0.0`
- **Objectif** : Consulter hors-ligne les 107 cantiques officiels en langue Fulfuldé sur Android et iOS.

## 02 Problem & Goal
Les recueils papier en Fulfuldé s'usent vite et les claviers mobiles standard ne proposent pas les lettres glottalisées (`ɓ`, `ɗ`, `ƴ`, `ŋ`). L'application permet de retrouver et lire n'importe quel cantique en moins de deux secondes sans Internet.

## 03 Core Features
1. **Catalogue hors-ligne** — 107 cantiques embarqués localement (`assets/data/hymns_fulfulde.json`).
2. **Recherche normalisée** — Correspondance automatique `b→ɓ`, `d→ɗ`, `y→ƴ`, `n→ŋ` sur numéro, titre et paroles.
3. **Pavé numérique** — Accès direct par numéro avec aperçu du titre.
4. **Favoris & Lecture** — Favoris persistants, taille de texte réglable et thèmes Clair, Sépia et Sombre.
