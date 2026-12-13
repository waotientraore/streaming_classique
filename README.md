# Version 1 - Application classique d'émissions de streaming

## Structure
Tout le code est dans `lib/main.dart` :
- `MonApplication` : point d'entrée, configure MaterialApp.
- `MapremierePage` : page d'accueil (AppBar, grille, BottomNavigationBar).
- `IdentificationStreaming` : carte réutilisable avec Hero et navigation.
- `partieGrilleImage` : grille réactive (package responsive_grid).
- `AlbumStreaming` : page de détails avec diffusions aléatoires.

## Exécution
1. `flutter pub get`
2. Placer les images dans `assets/images/`
3. `flutter run`