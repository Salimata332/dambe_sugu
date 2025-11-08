import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../services/storage_service.dart';
import '../../services/firestore_service.dart';
import '../../models/product_model.dart';
import '../../services/auth_service.dart';

// Page pour publier un produit (photo, prix, description, catégorie)
class AddProductPage extends StatefulWidget {
  const AddProductPage({Key? key}) : super(key: key);

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  String _category = 'Traditionnel';
  File? _image;
  bool _loading = false;
  final StorageService _storage = StorageService();
  final FirestoreService _firestore = FirestoreService();

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _image = File(picked.path));
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Publier un article')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Titre')),
          TextField(controller: _descCtrl, decoration: const InputDecoration(labelText: 'Description'), maxLines: 3),
          TextField(controller: _priceCtrl, decoration: const InputDecoration(labelText: 'Prix (FCFA)'), keyboardType: TextInputType.number),
          const SizedBox(height: 8),
          DropdownButton<String>(value: _category, items: const [
            DropdownMenuItem(value: 'Traditionnel', child: Text('Traditionnel')),
            DropdownMenuItem(value: 'Moderne', child: Text('Moderne')),
            DropdownMenuItem(value: 'Mixtes', child: Text('Mixtes')),
          ], onChanged: (v) => setState(() => _category = v ?? 'Traditionnel')),
          const SizedBox(height: 12),
          Row(children: [
            ElevatedButton(onPressed: _pickImage, child: const Text('Choisir une photo')),
            const SizedBox(width: 12),
            _image == null ? const Text('Aucune image') : const Text('Image sélectionnée')
          ]),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loading
                ? null
                : () async {
                    // Validation simple
                    final title = _titleCtrl.text.trim();
                    final desc = _descCtrl.text.trim();
                    final priceStr = _priceCtrl.text.trim();
                    if (title.isEmpty || desc.isEmpty || priceStr.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Veuillez remplir tous les champs')));
                      return;
                    }

                    final price = int.tryParse(priceStr.replaceAll(RegExp('[^0-9]'), '')) ?? 0;
                    if (price <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Prix invalide')));
                      return;
                    }

                    setState(() => _loading = true);
                    try {
                      String imageUrl = '';
                      if (_image != null) {
                        // Upload image dans Storage (chemin: products/<timestamp>.jpg)
                        final path = 'products/${DateTime.now().millisecondsSinceEpoch}.jpg';
                        imageUrl = await _storage.uploadFile(_image!, path);
                      }

                      // Récupérer l'ID du vendeur connecté via AuthService fourni par Provider
                      final auth = Provider.of<AuthService>(context, listen: false);
                      final uid = auth.currentUser?.uid;
                      if (uid == null) {
                        // Demander à l'utilisateur de se connecter avant de publier
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Veuillez vous connecter pour publier un produit')));
                        setState(() => _loading = false);
                        return;
                      }

                      // Création du modèle produit
                      final product = Product(
                        title: title,
                        description: desc,
                        price: price,
                        imageUrl: imageUrl,
                        sellerId: uid, // ID du vendeur connecté
                        category: _category,
                      );

                      // Ajout en base Firestore
                      await _firestore.addProduct(product);

                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Produit publié')));
                      Navigator.of(context).pop();
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erreur: $e')));
                    } finally {
                      if (mounted) setState(() => _loading = false);
                    }
                  },
            child: _loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Publier'),
          )
        ]),
      ),
    );
  }
}
