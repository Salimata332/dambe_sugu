import 'product_model.dart';

// Modèle simple pour un article dans le panier
class CartItem {
  final String productId;
  final String title;
  final int price; // en FCFA
  final String imageUrl;
  int quantity;

  CartItem({required this.productId, required this.title, required this.price, required this.imageUrl, this.quantity = 1});

  int get total => price * quantity;

  // Créer depuis Product
  factory CartItem.fromProduct(Product p) => CartItem(productId: p.id ?? '', title: p.title, price: p.price, imageUrl: p.imageUrl);
}
