import 'package:flutter_test/flutter_test.dart';
import 'package:supermarket_app/providers/product_provider.dart';
import 'package:supermarket_app/services/storage_service.dart';
import 'package:supermarket_app/models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ProductProvider Tests', () {
    late ProductProvider productProvider;
    late StorageService storageService;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      storageService = StorageService(prefs);
      productProvider = ProductProvider(storageService: storageService);
    });

    test('تحميل المنتجات من البيانات الوهمية', () {
      expect(productProvider.products.isNotEmpty, true);
      expect(productProvider.categories.isNotEmpty, true);
    });

    test('البحث عن منتج', () {
      productProvider.searchProducts('طماطم');
      final results = productProvider.filteredProducts;
      expect(results.any((p) => p.name.contains('طماطم')), true);
    });

    test('تصفية حسب التصنيف', () {
      productProvider.filterByCategory('خضروات');
      final results = productProvider.filteredProducts;
      expect(results.every((p) => p.category == 'خضروات'), true);
    });

    test('إضافة منتج جديد', () {
      final initialCount = productProvider.products.length;
      final newProduct = Product(
        id: 'test-prod',
        name: 'منتج اختبار',
        description: 'وصف اختباري',
        price: 50.0,
        image: 'https://example.com/test.jpg',
        category: 'خضروات',
        stock: 10,
        createdAt: DateTime.now(),
      );

      productProvider.addProduct(newProduct);
      expect(productProvider.products.length, initialCount + 1);
    });

    test('حذف منتج', () {
      if (productProvider.products.isNotEmpty) {
        final productId = productProvider.products.first.id;
        final initialCount = productProvider.products.length;
        productProvider.deleteProduct(productId);
        expect(productProvider.products.length, initialCount - 1);
      }
    });

    test('الحصول على منتج بالمعرف', () {
      if (productProvider.products.isNotEmpty) {
        final firstProduct = productProvider.products.first;
        final found = productProvider.getProductById(firstProduct.id);
        expect(found, isNotNull);
        expect(found!.id, firstProduct.id);
      }
    });

    test('إعادة تصفية البحث', () {
      productProvider.searchProducts('طماطم');
      productProvider.clearSearch();
      expect(productProvider.searchQuery, '');
    });
  });
}
