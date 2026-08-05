import 'cart_item.dart';

/// نموذج الطلب - Order Model
class AppOrder {
  final String id;
  final String customerName;
  final String phone;
  final String address;
  final String notes;
  final List<CartItem> products;
  final double total;
  final String status;
  final DateTime createdAt;

  const AppOrder({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.notes,
    required this.products,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  /// إنشاء من خريطة (Firestore)
  /// يدعم أنواع createdAt:
  /// - Firestore Timestamp (له .toDate())
  /// - int millisecondsSinceEpoch
  /// - DateTime مباشرة
  factory AppOrder.fromMap(Map<String, dynamic> map, String id) {
    return AppOrder(
      id: id,
      customerName: map['customerName'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      address: map['address'] as String? ?? '',
      notes: map['notes'] as String? ?? '',
      products: (map['products'] as List<dynamic>?)
              ?.map((item) => CartItem.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      total: (map['total'] as num?)?.toDouble() ?? 0.0,
      status: map['status'] as String? ?? 'pending',
      createdAt: _parseDateTime(map['createdAt']),
    );
  }

  /// تحليل قيمة التاريخ من أنواع مختلفة
  static DateTime _parseDateTime(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value;
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    // Firestore Timestamp له دالة toDate()
    try {
      return (value as dynamic).toDate() as DateTime;
    } catch (_) {
      return DateTime.now();
    }
  }

  /// التحويل لخريطة (Firestore)
  Map<String, dynamic> toMap() {
    return {
      'customerName': customerName,
      'phone': phone,
      'address': address,
      'notes': notes,
      'products': products.map((item) => item.toJson()).toList(),
      'total': total,
      'status': status,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  /// إنشاء نسخة مع تعديلات
  AppOrder copyWith({
    String? id,
    String? customerName,
    String? phone,
    String? address,
    String? notes,
    List<CartItem>? products,
    double? total,
    String? status,
    DateTime? createdAt,
  }) {
    return AppOrder(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      products: products ?? this.products,
      total: total ?? this.total,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// عدد المنتجات في الطلب
  int get productCount => products.fold(0, (total, item) => total + item.quantity);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppOrder && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'AppOrder(id: $id, customerName: $customerName, status: $status)';
}
