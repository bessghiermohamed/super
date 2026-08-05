import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../models/product.dart';
import '../../utils/theme.dart';
import '../../utils/helpers.dart';

/// شاشة لوحة الإدارة - Admin Screen
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة الإدارة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () => context.go('/welcome'),
            tooltip: 'العودة',
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return CustomScrollView(
            slivers: [
              // إحصائيات
              SliverToBoxAdapter(child: _buildStats(context, provider)),
              // أزرار الإدارة
              SliverToBoxAdapter(child: _buildAdminActions(context)),
              // عنوان المنتجات
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    'المنتجات',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textColor,
                    ),
                  ),
                ),
              ),
              // قائمة المنتجات
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        _buildProductListItem(context, provider, index),
                    childCount: provider.products.length,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 80)),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/admin/add-product'),
        tooltip: 'إضافة منتج',
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _buildStats(BuildContext context, ProductProvider provider) {
    final totalProducts = provider.products.length;
    final totalStock =
        provider.products.fold(0, (sum, p) => sum + p.stock);
    final lowStock =
        provider.products.where((p) => p.stock < 10).length;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _buildStatCard(
            context: context,
            icon: Icons.inventory_2_outlined,
            title: 'المنتجات',
            value: '$totalProducts',
            color: AppTheme.primaryColor,
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            context: context,
            icon: Icons.widgets_outlined,
            title: 'المخزون',
            value: '$totalStock',
            color: const Color(0xFF2196F3),
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            context: context,
            icon: Icons.warning_amber_rounded,
            title: 'مخزون منخفض',
            value: '$lowStock',
            color: AppTheme.warningColor,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 28, color: color),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                color: AppTheme.textSecondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => context.go('/home/orders'),
              icon: const Icon(Icons.receipt_long, size: 20),
              label: const Text(
                'الطلبات',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 14),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => context.go('/admin/add-product'),
              icon: const Icon(Icons.add_circle_outline, size: 20),
              label: const Text(
                'إضافة منتج',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductListItem(
    BuildContext context,
    ProductProvider provider,
    int index,
  ) {
    final product = provider.products[index];

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.surfaceColor,
          child: Text(
            product.category.isNotEmpty ? product.category[0] : '?',
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryColor,
            ),
          ),
        ),
        title: Text(
          product.name,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          '${AppHelpers.formatPrice(product.price)} | المخزون: ${product.stock}',
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 12,
            color: AppTheme.textSecondaryColor,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit_outlined, size: 20),
              color: const Color(0xFF2196F3),
              onPressed: () =>
                  context.go('/admin/edit-product/${product.id}'),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, size: 20),
              color: AppTheme.errorColor,
              onPressed: () => _deleteProduct(context, provider, product),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteProduct(
    BuildContext context,
    ProductProvider provider,
    Product product,
  ) async {
    final confirmed = await AppHelpers.showConfirmDialog(
      context,
      title: 'حذف المنتج',
      message: 'هل أنت متأكد من حذف "${product.name}"؟',
      confirmText: 'حذف',
      isDestructive: true,
    );

    if (confirmed == true) {
      provider.deleteProduct(product.id);
      if (context.mounted) {
        AppHelpers.showSnackBar(context, message: 'تم حذف المنتج بنجاح');
      }
    }
  }
}
