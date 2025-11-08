import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/cart_service.dart';

// Page panier : liste des articles, contrôle quantité et total
class CartPage extends StatelessWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Panier')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Expanded(
            child: cart.items.isEmpty
                ? const Center(child: Text('Votre panier est vide'))
                : ListView.separated(
                    itemCount: cart.items.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, i) {
                      final it = cart.items[i];
                      return ListTile(
                        leading: it.imageUrl.isNotEmpty ? Image.network(it.imageUrl, width: 56, height: 56, fit: BoxFit.cover) : const Icon(Icons.image, size: 48),
                        title: Text(it.title),
                        subtitle: Text('${it.price} FCFA • ${it.total} FCFA'),
                        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                          IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => cart.decrease(it.productId)),
                          Text('${it.quantity}'),
                          IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => cart.increase(it.productId)),
                          IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => cart.removeProduct(it.productId)),
                        ]),
                      );
                    },
                  ),
          ),

          // Récapitulatif et paiement
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text('${cart.totalPrice} FCFA', style: const TextStyle(fontSize: 18))]),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: cart.items.isEmpty ? null : () => Navigator.of(context).pushNamed('/checkout'),
                child: const Text('Procéder au paiement'),
              )
            ]),
          )
        ]),
      ),
    );
  }
}
