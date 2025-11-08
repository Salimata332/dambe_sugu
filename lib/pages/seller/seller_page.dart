import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/firestore_service.dart';
import '../../models/product_model.dart';
import '../../widgets/product_card.dart';
import '../../services/auth_service.dart';

// Page vendeur : gestion des produits, messages et statistiques (squelette)
class SellerPage extends StatelessWidget {
  const SellerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Espace Vendeur')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Statistiques rapides', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: const [
            _StatBox(title: 'Vues', value: '120'),
            _StatBox(title: 'Commandes', value: '12'),
            _StatBox(title: 'Revenus', value: '240000 FCFA')
          ]),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: () => Navigator.of(context).pushNamed('/add-product'), child: const Text('Ajouter un produit')),
          const SizedBox(height: 12),
          const Text('Mes produits', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          // Liste réactive des produits du vendeur via StreamBuilder
          Builder(builder: (context) {
            final auth = Provider.of<AuthService>(context);
            final uid = auth.currentUser?.uid;
            if (uid == null) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Connectez-vous pour voir vos produits.'),
              );
            }

            final fs = FirestoreService();
            return StreamBuilder<List<Product>>(
              stream: fs.sellerProductsStream(uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                if (snapshot.hasError) return Text('Erreur: ${snapshot.error}');
                final products = snapshot.data ?? [];
                if (products.isEmpty) return const Padding(padding: EdgeInsets.symmetric(vertical: 8.0), child: Text('Vous n\'avez pas encore de produits.'));
                return SizedBox(
                  height: 300,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) => SizedBox(width: 200, child: ProductCard(product: products[i])),
                  ),
                );
              },
            );
          }),
        ]),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String title;
  final String value;
  const _StatBox({Key? key, required this.title, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(children: [Text(value, style: const TextStyle(fontWeight: FontWeight.bold)), Text(title)]);
  }
}
