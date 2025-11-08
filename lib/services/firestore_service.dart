// Service pour l'accès à Firestore (produits, utilisateurs, commandes)
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Récupère la liste des produits (stream pour UI réactive)
  Stream<List<Product>> productsStream() {
    return _db.collection('products').snapshots().map((snap) {
      return snap.docs.map((doc) => Product.fromFirestore(doc)).toList();
    });
  }

  // Récupère les produits d'un vendeur spécifique
  Stream<List<Product>> sellerProductsStream(String sellerId) {
    return _db.collection('products').where('sellerId', isEqualTo: sellerId).snapshots().map((snap) {
      return snap.docs.map((doc) => Product.fromFirestore(doc)).toList();
    });
  }

  // Ajoute un produit
  Future<void> addProduct(Product p) async {
    await _db.collection('products').add(p.toMap());
  }

  // Récupère un produit par id
  Future<Product?> getProduct(String id) async {
    final doc = await _db.collection('products').doc(id).get();
    if (!doc.exists) return null;
    return Product.fromFirestore(doc);
  }
}
