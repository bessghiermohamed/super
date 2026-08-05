import 'package:flutter/material.dart';
import 'product_card.dart';
import '../../models/product.dart';

/// قائمة المنتجات - Product List Widget
class ProductList extends StatelessWidget {
  final List<Product> products;
  final Function(Product) onTap;

  const ProductList({
    super.key,
    required this.products,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined,
                size: 64, color: Color(0xFF9E9E9E)),
            SizedBox(height: 16),
            Text(
              'لا توجد منتجات',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 18,
                color: Color(0xFF757575),
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(
          product: products[index],
          onTap: () => onTap(products[index]),
        );
      },
    );
  }
}
