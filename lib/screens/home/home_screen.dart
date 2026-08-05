import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../utils/helpers.dart';
import '../../services/mock_data_service.dart';
import '../../models/product.dart';

/// الصفحة الرئيسية - Home Screen
/// تعرض التصنيفات والمنتجات مع البحث
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _bannerController;
  // متحكّم مستقل لحقل البحث: بدونه كان الحقل يُعاد بناؤه بالكامل
  // مع كل حرف (لأنه داخل Consumer يستمع لنفس الـ Provider الذي
  // يُحدَّث بواسطة onChanged نفسه)، ما يسبب قفز المؤشر خصوصاً
  // مع النص العربي RTL.
  late final TextEditingController _searchController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _bannerController = PageController(viewportFraction: 1.0);
    _searchController = TextEditingController();
    // تحميل البيانات عند الدخول للشاشة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<ProductProvider>();
      if (!provider.isInitialized && !provider.isLoading) {
        provider.refresh();
      }
    });
  }

  @override
  void dispose() {
    _bannerController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  /// تأخير بسيط قبل تطبيق البحث لتقليل عدد مرات إعادة الفلترة
  /// أثناء الكتابة (مفيد أكثر عند الانتقال لبحث حقيقي عبر Firestore)
  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        context.read<ProductProvider>().searchProducts(query);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: _buildAppBar(context),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          // حالة التحميل
          if (productProvider.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(
                    'جاري تحميل المنتجات...',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 16,
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            );
          }

          // حالة الخطأ
          if (productProvider.hasError) {
            return _buildErrorState(productProvider);
          }

          // حالة النجاح - عرض المنتجات
          return RefreshIndicator(
            onRefresh: () async {
              productProvider.refresh();
              // انتظار قليل لتحديث الواجهة
              await Future.delayed(const Duration(milliseconds: 500));
            },
            color: AppTheme.primaryColor,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // شريط البحث
                SliverToBoxAdapter(child: _buildSearchBar(context)),
                // التصنيفات
                SliverToBoxAdapter(child: _buildCategories(context, productProvider)),
                // البانر الإعلاني
                SliverToBoxAdapter(child: _buildBanner()),
                // عنوان المنتجات
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'المنتجات',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textColor,
                          ),
                        ),
                        Text(
                          '${productProvider.filteredProducts.length} منتج',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 14,
                            color: AppTheme.textSecondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // شبكة المنتجات
                _buildProductGrid(context, productProvider),
                // مسافة سفلية
                const SliverToBoxAdapter(
                  child: SizedBox(height: 24),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text(
        AppConstants.appName,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        Consumer<CartProvider>(
          builder: (context, cart, child) {
            return Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart, size: 28),
                  onPressed: () => context.go('/home/cart'),
                ),
                if (cart.itemCount > 0)
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: AppTheme.errorColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        '${cart.itemCount > 99 ? '99+' : cart.itemCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.receipt_long, size: 26),
          onPressed: () => context.go('/home/orders'),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, child) {
        return Container(
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: AppConstants.searchHint,
              prefixIcon: const Icon(Icons.search, color: AppTheme.primaryColor),
              suffixIcon: provider.searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _debounce?.cancel();
                        _searchController.clear();
                        provider.clearSearch();
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategories(BuildContext context, ProductProvider provider) {
    final categories = provider.categories;
    return Container(
      height: 52,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length + 1, // +1 for "All"
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildCategoryChip(
              context: context,
              label: 'الكل',
              icon: '🏪',
              isSelected: provider.selectedCategory == 'الكل',
              onTap: () => provider.filterByCategory('الكل'),
            );
          }
          final category = categories[index - 1];
          return _buildCategoryChip(
            context: context,
            label: category.name,
            icon: category.icon,
            isSelected: provider.selectedCategory == category.name,
            onTap: () => provider.filterByCategory(category.name),
          );
        },
      ),
    );
  }

  Widget _buildCategoryChip({
    required BuildContext context,
    required String label,
    required String icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text('$icon $label'),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: const Color(0xFFE8F5E9),
        labelStyle: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 13,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected ? AppTheme.primaryColor : AppTheme.textColor,
        ),
      ),
    );
  }

  Widget _buildBanner() {
    final banners = MockDataService.getBanners();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 150,
          child: PageView.builder(
            itemCount: banners.length,
            controller: _bannerController,
            itemBuilder: (context, index) {
              return CachedNetworkImage(
                imageUrl: banners[index],
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  child: const Center(
                    child: Icon(Icons.store, size: 40, color: AppTheme.primaryColor),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  child: const Icon(Icons.store, size: 40, color: AppTheme.primaryColor),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildProductGrid(BuildContext context, ProductProvider provider) {
    final products = provider.filteredProducts;

    if (products.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.inventory_2_outlined, size: 64, color: AppTheme.textHintColor),
              const SizedBox(height: 16),
              Text(
                AppConstants.noProductsMessage,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.68,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => _buildProductCard(context, products[index]),
          childCount: products.length,
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => context.go('/home/product/${product.id}'),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // صورة المنتج
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: _buildProductImage(product),
                  ),
                ),
                const SizedBox(height: 8),
                // اسم المنتج
                Text(
                  product.name,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 2),
                // السعر وزر الإضافة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppHelpers.formatPrice(product.price),
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    Consumer<CartProvider>(
                      builder: (context, cart, child) {
                        return SizedBox(
                          width: 30,
                          height: 30,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.add_circle,
                                size: 26, color: AppTheme.primaryColor),
                            onPressed: () {
                              cart.addItem(
                                productId: product.id,
                                name: product.name,
                                price: product.price,
                                image: product.image,
                              );
                              AppHelpers.showSnackBar(
                                context,
                                message: AppConstants.productAddedMessage,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// بناء صورة المنتج مع معالجة الأخطاء
  Widget _buildProductImage(Product product) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // خلفية بلون التصنيف
        Container(
          color: _getCategoryColor(product.category).withValues(alpha: 0.15),
        ),
        // أيقونة كخلفية
        Center(
          child: Icon(
            _getCategoryIcon(product.category),
            size: 40,
            color: _getCategoryColor(product.category).withValues(alpha: 0.3),
          ),
        ),
        // الصورة من الإنترنت
        CachedNetworkImage(
          imageUrl: product.image,
          fit: BoxFit.cover,
          placeholder: (context, url) => const SizedBox.shrink(),
          errorWidget: (context, url, error) => const SizedBox.shrink(),
        ),
      ],
    );
  }

  /// الحصول على لون التصنيف
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'خضروات':
        return Colors.green;
      case 'فواكه':
        return Colors.orange;
      case 'لحوم':
        return Colors.red;
      case 'ألبان':
        return Colors.blue;
      case 'مخبوزات':
        return const Color(0xFF8D6E63);
      case 'مشروبات':
        return Colors.teal;
      case 'حلويات':
        return Colors.pink;
      case 'منتجات جافة':
        return Colors.amber;
      default:
        return AppTheme.primaryColor;
    }
  }

  /// الحصول على أيقونة التصنيف
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'خضروات':
        return Icons.eco;
      case 'فواكه':
        return Icons.apple;
      case 'لحوم':
        return Icons.set_meal;
      case 'ألبان':
        return Icons.local_drink;
      case 'مخبوزات':
        return Icons.bakery_dining;
      case 'مشروبات':
        return Icons.local_cafe;
      case 'حلويات':
        return Icons.cake;
      case 'منتجات جافة':
        return Icons.grain;
      default:
        return Icons.shopping_bag;
    }
  }

  Widget _buildErrorState(ProductProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: AppTheme.errorColor),
            const SizedBox(height: 16),
            Text(
              provider.errorMessage.isNotEmpty
                  ? provider.errorMessage
                  : 'حدث خطأ أثناء تحميل المنتجات',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 16,
                color: AppTheme.textSecondaryColor,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: provider.refresh,
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}
