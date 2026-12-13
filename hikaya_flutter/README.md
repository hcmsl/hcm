# HIKAYA — La voix de ta famille, dans toutes les langues

Application 100% hors ligne pour enregistrer la voix des grands-parents,
construire l'arbre de la famille et créer un livre de famille imprimable.
Un seul code **Flutter + Dart** pour Android, iOS, Windows, macOS et Linux.

## Ce qui est déjà dans ce code (v1)
- Écran d'accueil adaptatif : gros boutons, mode grands-parents
- Sélecteur de langue (darija/arabe RTL, français, anglais, espagnol)
- Sens d'écriture RTL/LTR automatique selon la langue
- Enregistrement guidé : questions dans la langue choisie, grand bouton micro, minuteur
- Arbre de famille avec ajout de personnes
- Écran livre de famille
- `lib/langues.dart` : chaque langue = un pack (interface + questions),
  ajouter une langue ne touche pas au reste du code

## Lancer l'application
1. Installer Flutter : https://docs.flutter.dev/get-started/install
2. Dans ce dossier : `flutter create .` (génère les dossiers android/ios/windows)
3. `flutter pub get`
4. `flutter run` (téléphone branché, ou `-d windows` / `-d chrome`)

## Étapes suivantes (déjà préparées dans pubspec.yaml, en commentaires)
- **Étape 2 — audio réel + sauvegarde** : activer `record` + `just_audio`,
  base locale chiffrée Drift + SQLCipher, sauvegarde USB chiffrée
- **Étape 3 — livre PDF** : activer `pdf` + `printing`, génération 100% locale
- **Étape 4 — 12 langues** : ajouter pt, de, it, tr, ur, hi, id, sw
  avec questions écrites et enregistrées par des locuteurs natifs
- **Étape 5 — publication** : Google Play, App Store, Microsoft Store

## Règles du projet
- Aucun serveur, aucun compte, aucune donnée envoyée sur internet
- La mémoire reste dans la famille ; sauvegarde par clé USB
- Vérifier la marque « HIKAYA » dans chaque pays avant le lancement
