import 'package:flutter_test/flutter_test.dart';
import 'package:supermarket_app/models/cart_item.dart';
import 'package:supermarket_app/providers/cart_provider.dart';
import 'package:supermarket_app/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('CartProvider Tests', () {
    late CartProvider cartProvider;
    late StorageService storageService;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      storageService = StorageService(prefs);
      cartProvider = CartProvider(storageService: storageService);
    });

    test('السلة تبدأ فارغة', () {
      expect(cartProvider.isEmpty, true);
      expect(cartProvider.itemsCount, 0);
      expect(cartProvider.itemCount, 0);
      expect(cartProvider.totalAmount, 0.0);
    });

    test('إضافة منتج للسلة', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: 'https://example.com/tomato.jpg',
        quantity: 2,
      );

      expect(cartProvider.isNotEmpty, true);
      expect(cartProvider.itemsCount, 1);
      expect(cartProvider.itemCount, 2);
    });

    test('إضافة منتج موجود يزيد الكمية', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: 'https://example.com/tomato.jpg',
        quantity: 1,
      );

      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: 'https://example.com/tomato.jpg',
        quantity: 2,
      );

      expect(cartProvider.itemsCount, 1); // منتج واحد فقط
      expect(cartProvider.itemCount, 3); // الكمية 3
    });

    test('حساب المجموع الكلي بشكل صحيح', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 10.0,
        image: '',
        quantity: 2,
      );

      await cartProvider.addItem(
        productId: 'p2',
        name: 'خيار',
        price: 5.0,
        image: '',
        quantity: 3,
      );

      // 10 * 2 + 5 * 3 = 20 + 15 = 35
      expect(cartProvider.totalAmount, 35.0);
    });

    test('حذف منتج من السلة', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: '',
      );

      await cartProvider.removeItem('p1');
      expect(cartProvider.isEmpty, true);
    });

    test('تحديث كمية منتج', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: '',
        quantity: 1,
      );

      await cartProvider.updateQuantity('p1', 5);
      expect(cartProvider.itemCount, 5);
    });

    test('زيادة الكمية بواحد', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: '',
        quantity: 1,
      );

      await cartProvider.incrementQuantity('p1');
      expect(cartProvider.itemCount, 2);
    });

    test('نقصان الكمية بواحد', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: '',
        quantity: 3,
      );

      await cartProvider.decrementQuantity('p1');
      expect(cartProvider.itemCount, 2);
    });

    test('تفريغ السلة', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: '',
      );

      await cartProvider.addItem(
        productId: 'p2',
        name: 'خيار',
        price: 8.0,
        image: '',
      );

      await cartProvider.clearCart();
      expect(cartProvider.isEmpty, true);
      expect(cartProvider.itemsCount, 0);
    });

    test('التحقق من وجود منتج في السلة', () async {
      await cartProvider.addItem(
        productId: 'p1',
        name: 'طماطم',
        price: 12.50,
        image: '',
      );

      expect(cartProvider.isInCart('p1'), true);
      expect(cartProvider.isInCart('p2'), false);
    });
  });
}
