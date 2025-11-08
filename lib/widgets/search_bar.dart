import 'package:flutter/material.dart';

// Simple barre de recherche utilisée sur la page d'accueil
// Renommée en `CustomSearchBar` pour éviter un conflit de nom avec
// `SearchBar` introduit dans certaines versions de Flutter.
class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Que veux-tu porter aujourd\'hui ?',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}
