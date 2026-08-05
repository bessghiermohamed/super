import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';
import '../services/storage_service.dart';
import '../utils/constants.dart';

/// مزود الطلبات - Order Provider
/// يدير حالة الطلبات وعمليات إنشائها وتتبعها
class OrderProvider extends ChangeNotifier {
  final StorageService _storageService;

  OrderProvider({required StorageService storageService})
      : _storageService = storageService;

  // === الحالة ===
  List<AppOrder> _orders = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';

  // === Getters ===
  List<AppOrder> get orders => List.unmodifiable(_orders);
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;

  /// الطلبات حسب الحالة
  List<AppOrder> getOrdersByStatus(String status) {
    return _orders.where((order) => order.status == status).toList();
  }

  /// الطلبات قيد الانتظار
  List<AppOrder> get pendingOrders =>
      getOrdersByStatus(AppConstants.orderStatusPending);

  /// الطلبات المؤكدة
  List<AppOrder> get confirmedOrders =>
      getOrdersByStatus(AppConstants.orderStatusConfirmed);

  /// إنشاء طلب جديد
  Future<String?> createOrder({
    required String customerName,
    required String phone,
    required String address,
    required List<CartItem> products,
    required double total,
    String notes = '',
  }) async {
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      // إنشاء معرف الطلب
      final orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch}';

      // إنشاء كائن الطلب
      final order = AppOrder(
        id: orderId,
        customerName: customerName,
        phone: phone,
        address: address,
        notes: notes,
        products: products,
        total: total,
        status: AppConstants.orderStatusPending,
        createdAt: DateTime.now(),
      );

      // إضافة الطلب للقائمة المحلية
      _orders.insert(0, order);

      // حفظ بيانات العميل محلياً
      await _storageService.saveCustomerData(
        name: customerName,
        phone: phone,
        address: address,
        notes: notes,
      );

      _isLoading = false;
      notifyListeners();

      return orderId;
    } catch (e) {
      _isLoading = false;
      _hasError = true;
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// تحميل الطلبات من Firestore
  Future<void> loadOrders() async {
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      // حالياً نستخدم البيانات المحلية
      // سيتم الربط بـ Firestore في المرحلة النهائية
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _hasError = true;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// تحديث حالة الطلب
  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(status: newStatus);
      notifyListeners();

      // سيتم التحديث في Firestore لاحقاً
    }
  }

  /// حذف طلب
  Future<void> deleteOrder(String orderId) async {
    _orders.removeWhere((order) => order.id == orderId);
    notifyListeners();
  }

  /// الحصول على طلب بواسطة المعرف
  AppOrder? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  /// إعادة تعيين حالة الخطأ
  void clearError() {
    _hasError = false;
    _errorMessage = '';
    notifyListeners();
  }
}
