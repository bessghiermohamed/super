import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../utils/helpers.dart';
import '../../models/product.dart';

/// شاشة تفاصيل المنتج - Product Detail Screen
class ProductDetailScreen extends StatelessWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, productProvider, child) {
        final product = productProvider.getProductById(productId);

        if (product == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('المنتج غير موجود')),
            body: const Center(child: Text('لم يتم العثور على المنتج')),
          );
        }

        return _ProductDetailContent(product: product);
      },
    );
  }
}

class _ProductDetailContent extends StatefulWidget {
  final Product product;

  const _ProductDetailContent({required this.product});

  @override
  State<_ProductDetailContent> createState() => _ProductDetailContentState();
}

class _ProductDetailContentState extends State<_ProductDetailContent> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة المنتج
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: product.image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 280,
                placeholder: (context, url) => Container(
                  height: 280,
                  color: AppTheme.surfaceColor,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 280,
                  color: AppTheme.surfaceColor,
                  child: const Icon(Icons.image_not_supported,
                      size: 64, color: AppTheme.textHintColor),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // اسم المنتج
            Text(
              product.name,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 8),

            // التصنيف
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                product.category,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // الوصف
            Text(
              product.description,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 15,
                height: 1.6,
                color: AppTheme.textSecondaryColor,
              ),
            ),
            const SizedBox(height: 24),

            // السعر
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'السعر:',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textColor,
                  ),
                ),
                Text(
                  AppHelpers.formatPrice(product.price),
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // المخزون
            Row(
              children: [
                const Text(
                  'الحالة:',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    color: AppTheme.textSecondaryColor,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  product.isAvailable ? Icons.check_circle : Icons.cancel,
                  size: 18,
                  color: product.isAvailable
                      ? AppTheme.successColor
                      : AppTheme.errorColor,
                ),
                const SizedBox(width: 4),
                Text(
                  product.isAvailable
                      ? 'متوفر (${product.stock})'
                      : 'غير متوفر',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    color: product.isAvailable
                        ? AppTheme.successColor
                        : AppTheme.errorColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // اختيار الكمية
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed:
                      _quantity > 1 ? () => setState(() => _quantity--) : null,
                  icon: const Icon(Icons.remove_circle_outline, size: 36),
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: 16),
                Container(
                  width: 60,
                  height: 48,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.dividerColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$_quantity',
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textColor,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: _quantity < AppConstants.maxQuantity
                      ? () => setState(() => _quantity++)
                      : null,
                  icon: const Icon(Icons.add_circle_outline, size: 36),
                  color: AppTheme.primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // زر الإضافة للسلة
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed:
                    product.isAvailable ? () => _addToCart(context) : null,
                icon: const Icon(Icons.add_shopping_cart, size: 24),
                label: Text(
                  'إضافة للسلة - ${AppHelpers.formatPrice(product.price * _quantity)}',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addToCart(BuildContext context) {
    context.read<CartProvider>().addItem(
          productId: widget.product.id,
          name: widget.product.name,
          price: widget.product.price,
          image: widget.product.image,
          quantity: _quantity,
        );
    AppHelpers.showSnackBar(
      context,
      message: 'تمت إضافة ${widget.product.name} للسلة ($_quantity)',
    );
  }
}
