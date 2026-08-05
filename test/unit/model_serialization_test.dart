import 'package:flutter_test/flutter_test.dart';
import 'package:supermarket_app/models/order.dart';
import 'package:supermarket_app/models/product.dart';

void main() {
  group('Model serialization', () {
    test('Product.fromMap accepts millisecond timestamps', () {
      final createdAt = DateTime(2026, 1, 2, 3, 4, 5);
      final product = Product.fromMap({
        'name': 'منتج',
        'description': 'وصف',
        'price': 10,
        'image': '',
        'category': 'خضروات',
        'stock': 5,
        'createdAt': createdAt.millisecondsSinceEpoch,
      }, 'p1');

      expect(product.createdAt, createdAt);
    });

    test('AppOrder.fromMap accepts millisecond timestamps', () {
      final createdAt = DateTime(2026, 1, 2, 3, 4, 5);
      final order = AppOrder.fromMap({
        'customerName': 'عميل',
        'phone': '01000000000',
        'address': 'عنوان',
        'products': <Map<String, dynamic>>[],
        'total': 25,
        'status': 'pending',
        'createdAt': createdAt.millisecondsSinceEpoch,
      }, 'o1');

      expect(order.createdAt, createdAt);
    });

    test('Product.fromMap handles null createdAt', () {
      final product = Product.fromMap({
        'name': 'منتج',
        'description': 'وصف',
        'price': 10,
        'image': '',
        'category': 'خضروات',
        'stock': 5,
      }, 'p1');

      // Should default to a valid DateTime (not null)
      expect(product.createdAt, isNotNull);
    });

    test('Product round-trip toMap/fromMap preserves data', () {
      final now = DateTime.now();
      final original = Product(
        id: 'p1',
        name: 'طماطم',
        description: 'طماطم طازجة',
        price: 12.5,
        image: 'https://example.com/tomato.jpg',
        category: 'خضروات',
        stock: 50,
        createdAt: now,
      );

      final map = original.toMap();
      final restored = Product.fromMap(map, 'p1');

      expect(restored.name, original.name);
      expect(restored.description, original.description);
      expect(restored.price, original.price);
      expect(restored.image, original.image);
      expect(restored.category, original.category);
      expect(restored.stock, original.stock);
    });

    test('AppOrder round-trip toMap/fromMap preserves data', () {
      final now = DateTime.now();
      final original = AppOrder(
        id: 'o1',
        customerName: 'أحمد',
        phone: '01012345678',
        address: 'القاهرة',
        notes: 'توصيل سريع',
        products: [],
        total: 100.0,
        status: 'pending',
        createdAt: now,
      );

      final map = original.toMap();
      final restored = AppOrder.fromMap(map, 'o1');

      expect(restored.customerName, original.customerName);
      expect(restored.phone, original.phone);
      expect(restored.address, original.address);
      expect(restored.notes, original.notes);
      expect(restored.total, original.total);
      expect(restored.status, original.status);
    });
  });
}
