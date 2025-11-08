import 'package:flutter/material.dart';

// Liste simple de catégories (Traditionnel, Moderne, Mixtes)
class CategoryList extends StatelessWidget {
  const CategoryList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final categories = ['Traditionnel', 'Moderne', 'Mixtes'];
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) => Chip(
          label: Text(categories[index]),
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}
