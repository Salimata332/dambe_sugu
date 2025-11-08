import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product_model.dart';

// Service de gestion du panier en mémoire
// Fournit les opérations basiques: ajouter, supprimer, incr/decr quantité, total
class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (s, i) => s + i.quantity);

  int get totalPrice => _items.fold(0, (s, i) => s + i.total);

  // Ajoute un produit au panier. Si existe déjà, incrémente la quantité
  void addProduct(Product p) {
    final index = _items.indexWhere((it) => it.productId == (p.id ?? ''));
    if (index >= 0) {
      _items[index].quantity += 1;
    } else {
      _items.add(CartItem.fromProduct(p));
    }
    notifyListeners();
  }

  void removeProduct(String productId) {
    _items.removeWhere((it) => it.productId == productId);
    notifyListeners();
  }

  void increase(String productId) {
    final it = _items.firstWhere((e) => e.productId == productId, orElse: () => throw StateError('Not found'));
    it.quantity += 1;
    notifyListeners();
  }

  void decrease(String productId) {
    final it = _items.firstWhere((e) => e.productId == productId, orElse: () => throw StateError('Not found'));
    if (it.quantity > 1) {
      it.quantity -= 1;
    } else {
      _items.remove(it);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
