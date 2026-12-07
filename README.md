# Gestion Tournoi

Application mobile développée avec Flutter et Dart pour organiser un championnat de football.

## Fonctionnalités
- Page d'accueil avec image de fond
- Ajout et suppression des équipes (8 équipes maximum)
- Génération automatique du calendrier (tous contre tous)
- Saisie des scores de chaque match
- Classement calculé et trié automatiquement (points, différence de buts, buts marqués)

## Technologies
Flutter, Dart, Material Design

## Lancer le projet

Prérequis : [Flutter](https://docs.flutter.dev/get-started/install) installé.

```bash
git clone https://github.com/achraflaghlali6-art/gestion_tournoi.git
cd gestion_tournoi
flutter pub get
flutter run -d chrome
```

Pour tester sur un téléphone Android, branche-le en USB (débogage USB activé) puis lance `flutter run`.

## Améliorations prévues
- Sauvegarde locale des données (SQLite)
- Historique des confrontations via une API de football
- Phases finales et 16 équipes

## Auteur
Achraf Laghlali, étudiant en ingénierie des systèmes d'information et de communication (ENSA El Jadida)
