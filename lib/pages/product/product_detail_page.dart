import 'package:flutter/material.dart';

// Page de détail produit (squelette)
class ProductDetailPage extends StatelessWidget {
  final String productId;
  const ProductDetailPage({Key? key, required this.productId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Pour la démo : page statique. Dans une vraie app on charge le produit via Firestore
    return Scaffold(
      appBar: AppBar(title: const Text('Détails')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(height: 220, color: Colors.grey[300], child: const Center(child: Icon(Icons.image, size: 96))),
          const SizedBox(height: 12),
          const Text('Nom du produit', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Description détaillée du produit, tissu, taille, historique culturel...'),
          const SizedBox(height: 12),
          Row(children: [
            ElevatedButton(onPressed: () => Navigator.of(context).pushNamed('/checkout'), child: const Text('Acheter maintenant')),
            const SizedBox(width: 8),
            OutlinedButton(onPressed: () {/* Contact vendeur */}, child: const Text('Contacter le vendeur'))
          ])
        ]),
      ),
    );
  }
}
