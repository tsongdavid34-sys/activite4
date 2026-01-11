import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: pageAccueil(),
    );
  }
}

class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Met les icônes (menu et recherche) en blanc
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Magazine Infos", 
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.pink,
        leading: const Icon(Icons.menu),
        actions: const [Icon(Icons.search), SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image principale à partir des assets
            Image.asset('assets/images/magazineInfo.jpg'),
            const partieTitre(),
            const partieTexte(),
            const partielcone(),
            const partieRubrique(),
          ],
        ),
      ),
      // Bouton rose "click" en bas à droite avec texte blanc
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.pink,
        child: const Text(
          "click", 
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class partieTitre extends StatelessWidget {
  const partieTitre({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Bienvenue au Magazine Infos", 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            "Votre magazine numérique, votre source d'inspiration", 
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class partieTexte extends StatelessWidget {
  const partieTexte({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        "Magazine Infos est bien plus qu'un simple magazine d'informations. C'est votre passerelle vers le monde, une source inestimable de connaissances et d'actualités soigneusement sélectionnées pour vous éclairer sur les enjeux mondiaux, la culture, la science, la, et voir même le divertissement (le jeux).",
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class partielcone extends StatelessWidget {
  const partielcone({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildItem(Icons.phone, "TEL"),
          _buildItem(Icons.email, "MAIL"),
          _buildItem(Icons.share, "PARTAGE"),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.pink),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.pink)),
      ],
    );
  }
}

class partieRubrique extends StatelessWidget {
  const partieRubrique({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(child: _imageArrondie('assets/images/image1.jpg')),
          const SizedBox(width: 10),
          Expanded(child: _imageArrondie('assets/images/image2.jpg')),
        ],
      ),
    );
  }

  Widget _imageArrondie(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(path, fit: BoxFit.cover),
    );
  }
}
