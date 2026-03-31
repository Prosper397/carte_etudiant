import 'package:flutter/material.dart';


void main() {
  runApp(const MonApp());
}

class MonApp extends StatelessWidget {
  const MonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carte Étudiant',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const PageAccueil(),
    );
  }
}
class CarteEtudiant extends StatelessWidget {
  final String nom;
  final String filiere;
  final double note;

  const CarteEtudiant({
    super.key,
    required this.nom,
    required this.filiere,  // sont non-nullable (String, double) donc obligatoires
    required this.note,
  });

  // Méthode BUILD : décrit l'interface graphique du Widget
  @override
  Widget build(BuildContext context) {
    // ça retourne 1 composant de type "Carte"(fond blanc + ombre)
    return Card(
      margin: const EdgeInsets.all(8),  // espace extérieur de 8 pixels
      child: Padding(
        padding: const EdgeInsets.all(16),  // espace intérieur de 16 px
        child: Column(
          // Alignons le contenu au début(à gauche) de la colonne
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Affichons le nom avec 1 style de texte large(Titre)
            Text(
              nom,
              style: Theme.of(context).textTheme.titleLarge, //
            ),
            // Affichons la filière avec une couleur grise
            Text(
              filiere,
              style: const TextStyle(color: Colors.grey),
            ),
            // Affichons la note via l'interpolation de chaîne($note)
            Text('Note: $note/20'),
          ],
        ),
      ),
    );
  }
}


// Page principale avec liste d'étudiants
class PageAccueil extends StatelessWidget{
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context){
    // Liste d'étudiants de test
    final etudiants = [
      {'nom':'Prosper Folly', 'filiere':'Informatique', 'note':17.5},
      {'nom':'Marcelin Kofi', 'filiere':'Mathématiques', 'note':14.0},
      {'nom':'Nouridine Tchadjei', 'filiere':'Physique', 'note':12.5},
      {'nom':'Crédo Hountodji', 'filiere':'Informatique', 'note':19.0},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cartes  Étudiants'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: etudiants.length,
        itemBuilder: (context, index) {
          final e = etudiants[index];
          return CarteEtudiant(
          nom: e['nom'] as String,
          filiere : e['filiere'] as String,
          note : e['note'] as double,);

        },
      ),
    );
  }
}