import 'package:flutter/material.dart';
import '../widgets/search_bar.dart';
import '../widgets/category_list.dart';
import '../widgets/product_card.dart';

// Page d'accueil avec recherche, catégories et produits populaires
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Pour la démo on utilise une grille statique. Dans une vraie app,
    // on écouterait Firestore via un service/flux.
    return Scaffold(
      appBar: AppBar(title: const Text('Dambe Sugu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const CustomSearchBar(),
          const SizedBox(height: 12),
          const CategoryList(),
          const SizedBox(height: 12),
          const Text('Produits populaires', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 2,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: List.generate(4, (i) => ProductCard()),
          )
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/add-product'),
        child: const Icon(Icons.add),
        tooltip: 'Publier un article',
      ),
    );
  }
}
