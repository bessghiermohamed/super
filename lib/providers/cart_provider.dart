import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../services/storage_service.dart';
import '../utils/constants.dart';

/// مزود السلة - Cart Provider
/// يدير حالة سلة التسوق والعمليات عليها
class CartProvider extends ChangeNotifier {
  final StorageService _storageService;

  CartProvider({required StorageService storageService})
      : _storageService = storageService {
    _loadCartFromStorage();
  }

  // === الحالة ===
  List<CartItem> _items = [];
  bool _isLoading = false;

  // === Getters ===
  List<CartItem> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;

  /// عدد عناصر السلة
  int get itemCount => _items.fold(0, (total, item) => total + item.quantity);

  /// عدد أنواع المنتجات في السلة
  int get itemsCount => _items.length;

  /// هل السلة فارغة؟
  bool get isEmpty => _items.isEmpty;

  /// هل السلة غير فارغة؟
  bool get isNotEmpty => _items.isNotEmpty;

  /// المجموع الكلي
  double get totalAmount {
    return _items.fold(0.0, (total, item) => total + (item.price * item.quantity));
  }

  /// تحميل السلة من التخزين المحلي
  void _loadCartFromStorage() {
    _isLoading = true;
    notifyListeners();

    // استخدام Future.microtask لضمان تحديث الواجهة
    Future.microtask(() {
      try {
        final cartJson = _storageService.getCartItems();
        if (cartJson != null) {
          final List<dynamic> decoded = jsonDecode(cartJson);
          _items = decoded.map((item) => CartItem.fromJson(item)).toList();
        }
      } catch (e) {
        // في حالة الخطأ، نبدأ بسلة فارغة
        _items = [];
        debugPrint('CartProvider: خطأ في تحميل السلة: $e');
      }

      _isLoading = false;
      debugPrint('✅ CartProvider: تم تحميل ${_items.length} عنصر من السلة');
      notifyListeners();
    });
  }

  /// حفظ السلة في التخزين المحلي
  Future<void> _saveCartToStorage() async {
    try {
      final cartJson = jsonEncode(_items.map((item) => item.toJson()).toList());
      await _storageService.saveCartItems(cartJson);
    } catch (e) {
      // تجاهل أخطاء الحفظ المحلي
      debugPrint('Error saving cart to storage: $e');
    }
  }

  /// إضافة منتج للسلة
  Future<void> addItem({
    required String productId,
    required String name,
    required double price,
    required String image,
    int quantity = 1,
  }) async {
    // البحث عن المنتج في السلة
    final existingIndex = _items.indexWhere(
      (item) => item.productId == productId,
    );

    if (existingIndex != -1) {
      // المنتج موجود مسبقاً - زيادة الكمية
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      // إضافة منتج جديد
      _items.add(CartItem(
        productId: productId,
        name: name,
        price: price,
        image: image,
        quantity: quantity,
      ));
    }

    notifyListeners();
    await _saveCartToStorage();
  }

  /// إزالة منتج من السلة
  Future<void> removeItem(String productId) async {
    _items.removeWhere((item) => item.productId == productId);
    notifyListeners();
    await _saveCartToStorage();
  }

  /// تحديث كمية منتج
  Future<void> updateQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      await removeItem(productId);
      return;
    }

    if (quantity > AppConstants.maxQuantity) return;

    final index = _items.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      _items[index] = _items[index].copyWith(quantity: quantity);
      notifyListeners();
      await _saveCartToStorage();
    }
  }

  /// زيادة كمية منتج بواحد
  Future<void> incrementQuantity(String productId) async {
    final index = _items.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      final newQuantity = _items[index].quantity + 1;
      if (newQuantity <= AppConstants.maxQuantity) {
        await updateQuantity(productId, newQuantity);
      }
    }
  }

  /// نقصان كمية منتج بواحد
  Future<void> decrementQuantity(String productId) async {
    final index = _items.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      final newQuantity = _items[index].quantity - 1;
      if (newQuantity >= AppConstants.minQuantity) {
        await updateQuantity(productId, newQuantity);
      }
    }
  }

  /// تفريغ السلة بالكامل
  Future<void> clearCart() async {
    _items = [];
    notifyListeners();
    await _storageService.clearCartItems();
  }

  /// هل المنتج موجود في السلة؟
  bool isInCart(String productId) {
    return _items.any((item) => item.productId == productId);
  }

  /// كمية منتج معين في السلة
  int getQuantity(String productId) {
    final index = _items.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      return _items[index].quantity;
    }
    return 0;
  }
}
