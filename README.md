# Version 1 - Application classique d'émissions de streaming

## Structure
Tout le code est dans `lib/main.dart` :
- `MonApplication` : point d'entrée, configure MaterialApp.
- `MapremierePage` : page d'accueil (AppBar, grille, BottomNavigationBar).
- `IdentificationStreaming` : carte réutilisable avec Hero et navigation.
- `partieGrilleImage` : grille réactive (package responsive_grid).
- `AlbumStreaming` : page de détails avec diffusions aléatoires.

## Aperçu de l'application

![Écran d'accueil](screenshots/accueil.png)
![Écran de detail](screenshots/detail1.png)
![Écran de detail](screenshots/detail2.png)
![Écran de detail](screenshots/detail3.png)
![Écran de detail](screenshots/detail4.png)




## Schéma MVC

![Schéma MVC](screenshots/schema_mvc.png)

## Exécution
1. `flutter pub get`
2. Placer les images dans `assets/images/`
3. `flutter run`