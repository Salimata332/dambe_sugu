import 'package:cloud_firestore/cloud_firestore.dart';

// Modèle Produit
class Product {
  String? id;
  String title;
  String description;
  int price; // en FCFA
  String imageUrl;
  String sellerId;
  String category; // Traditionnel, Moderne, Mixtes

  Product({this.id, required this.title, required this.description, required this.price, required this.imageUrl, required this.sellerId, required this.category});

  // Crée un Product depuis Firestore DocumentSnapshot
  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0) as int,
      imageUrl: data['imageUrl'] ?? '',
      sellerId: data['sellerId'] ?? '',
      category: data['category'] ?? 'Mixtes',
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'price': price,
        'imageUrl': imageUrl,
        'sellerId': sellerId,
        'category': category,
      };
}
