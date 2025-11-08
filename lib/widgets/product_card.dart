import 'package:flutter/material.dart';
import '../models/product_model.dart';

// Widget carte produit réutilisable affichant un Product
class ProductCard extends StatelessWidget {
  final Product? product;
  const ProductCard({Key? key, this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = product?.title ?? 'Titre';
    final price = product != null ? '${product!.price} FCFA' : 'Prix';
    final imageUrl = product?.imageUrl ?? '';
    final productId = product?.id ?? '0';

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: () => Navigator.of(context).pushNamed('/product/$productId'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                image: imageUrl.isNotEmpty ? DecorationImage(fit: BoxFit.cover, image: NetworkImage(imageUrl)) : null,
              ),
              child: imageUrl.isEmpty ? const Center(child: Icon(Icons.image, size: 48)) : null,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(price, style: const TextStyle(color: Colors.black)),
            ]),
          )
        ]),
      ),
    );
  }
}
