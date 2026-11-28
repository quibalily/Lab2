import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_tile.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final List<Product> items;
  final VoidCallback onToggleTheme;

  const CatalogPage({
    super.key,
    required this.items,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('°❀⋆.ೃ࿔*:･ ily °❀⋆.ೃ࿔*:･'),
  centerTitle: true,
  actions: [
    IconButton(
      onPressed: onToggleTheme,
      icon: const Icon(Icons.dark_mode),
      tooltip: 'Toggle dark mode',
    ),
  ],
),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;

          if (w < 600) {
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) => ProductTile(
                product: items[i],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        product: items[i],
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w < 840 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: items.length,
            itemBuilder: (_, i) => ProductCard(
              product: items[i],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailPage(
                      product: items[i],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}