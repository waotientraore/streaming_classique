// =============================================
// Activité n°1 - Version 1 simple
// Application d'émissions de streaming
// =============================================

import 'dart:math'; // pour générer des valeurs aléatoires (Random)

import 'package:flutter/material.dart'; // widgets de Flutter
import 'package:responsive_grid/responsive_grid.dart'; // grille réactive

// Point d'entrée de l'application : lance la classe MonApplication.
void main() {
  runApp(const MonApplication());
}

// ------------------------------------------------------------
// 1) MonApplication : racine de l'application (StatelessWidget)
// ------------------------------------------------------------
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp configure l'application : titre, thème, page d'accueil.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Émissions en streaming',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amber),
      home: const MapremierePage(), // page d'accueil
    );
  }
}

// ------------------------------------------------------------
// 2) MapremierePage : page d'accueil (StatefulWidget)
//    Stateful car l'onglet sélectionné de la barre du bas change.
// ------------------------------------------------------------
class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {
  // Index de l'onglet actif (0 = Accueil, 1 = Recherche, 2 = Profil).
  int _indexSelectionne = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- AppBar : bouton recherche, titre, bouton liste (couleur amber) ---
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {}, // pas d'implémentation pour l'instant
        ),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.list), onPressed: () {})],
      ),

      // --- Body : la grille d'images, centrée ---
      body: Center(child: partieGrilleImage()),

      // --- BottomNavigationBar : Accueil, Recherche, Profil ---
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexSelectionne,
        onTap: (index) {
          // setState redessine l'écran avec le nouvel onglet sélectionné
          setState(() {
            _indexSelectionne = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// 3) IdentificationStreaming : carte réutilisable d'une émission
//    Image + nom + chaîne, et navigation vers la page de détails.
// ------------------------------------------------------------
class IdentificationStreaming extends StatelessWidget {
  final String tagStream; // étiquette unique pour l'animation Hero
  final String imageStream; // chemin de l'image
  final String NomStream; // nom de l'émission
  final String ChaineRadio; // nom de la chaîne radio

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    // Container : forme + ombre pour un aspect en relief
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      // ClipRRect : arrondit les coins du contenu
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        // GestureDetector : détecte l'appui de l'utilisateur
        child: GestureDetector(
          onTap: () {
            // Navigation vers la page de détails en passant les infos
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AlbumStreaming(
                  tagStream: tagStream,
                  imageStream: imageStream,
                  NomStream: NomStream,
                  ChaineRadio: ChaineRadio,
                ),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero : transition fluide de l'image vers la page de détails
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Si l'image est introuvable, on affiche un remplaçant
                  errorBuilder: (_, __, ___) => Container(
                    height: 120,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),
              // Conteneur avec le nom de l'émission et la chaîne radio
              Container(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NomStream,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      ChaineRadio,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// 4) partieGrilleImage : grille réactive d'émissions
// ------------------------------------------------------------
class partieGrilleImage extends StatelessWidget {
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ResponsiveGridList(
        desiredItemWidth: 160, // largeur souhaitée d'un élément (pixels)
        minSpacing: 12, // espacement minimal entre les éléments
        children: const [
          IdentificationStreaming(
            tagStream: 'Streaming Documentaires',
            imageStream: 'assets/images/documentaires.jpg',
            NomStream: 'Documentaires',
            ChaineRadio: 'Radio 4',
          ),
          IdentificationStreaming(
            tagStream: 'Streaming Mode',
            imageStream: 'assets/images/mode.jpg',
            NomStream: 'Tendances Mode',
            ChaineRadio: 'Radio 3',
          ),
          IdentificationStreaming(
            tagStream: 'Streaming Enquêtes',
            imageStream: 'assets/images/enquetes.jpg',
            NomStream: 'Enquêtes Criminelles',
            ChaineRadio: 'Radio 2',
          ),
          IdentificationStreaming(
            tagStream: 'Streaming Foot',
            imageStream: 'assets/images/foot.jpg',
            NomStream: 'Match de Foot',
            ChaineRadio: 'Radio 5',
          ),
          IdentificationStreaming(
            tagStream: 'Streaming Météo',
            imageStream: 'assets/images/meteo.jpg',
            NomStream: 'Streaming Météo',
            ChaineRadio: 'Radio 1',
          ),
          IdentificationStreaming(
            tagStream: 'Streaming News',
            imageStream: 'assets/images/news.jpg',
            NomStream: 'Que des news',
            ChaineRadio: 'Radio 4', // Utiliser / au lieu de \ dans les chemins
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// 5) AlbumStreaming : page de détails d'une émission
// ------------------------------------------------------------
class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  // Génère une date aléatoire lisible (format AAAA-MM-JJ) en 2023.
  String _dateAleatoire(Random random) {
    final date = DateTime(2023, 1, 1).add(Duration(days: random.nextInt(273)));
    final mois = date.month.toString().padLeft(2, '0');
    final jour = date.day.toString().padLeft(2, '0');
    return '${date.year}-$mois-$jour';
  }

  @override
  Widget build(BuildContext context) {
    final random = Random();

    // Numéros de diffusion 1 à 5, mélangés
    final numeros = [1, 2, 3, 4, 5]..shuffle(random);

    return Scaffold(
      extendBodyBehindAppBar: true, // l'image passe derrière la barre du haut
      appBar: AppBar(
        backgroundColor: Colors.black26,
        elevation: 0,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.favorite),
          ),
        ],
      ),
      body: Column(
        children: [
          // Image de fond avec animation Hero (même tag que la carte)
          Hero(
            tag: tagStream,
            child: Image.asset(
              imageStream,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(height: 300, color: Colors.grey.shade300),
            ),
          ),
          // Bandeau violet : nom de l'émission et chaîne radio
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  NomStream,
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                ),
                Text(
                  ChaineRadio,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          // Liste des diffusions : numéro, icône volume, date
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: numeros.map((n) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Diffusion $n - '),
                      const Icon(Icons.volume_up),
                      Text(' Date: ${_dateAleatoire(random)}'),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
