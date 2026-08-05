import 'package:flutter/material.dart';
import 'constants.dart';
import 'theme.dart';

/// دوال مساعدة - Helper Utilities
/// يحتوي على دوال عامة مستخدمة في أماكن متعددة بالتطبيق
class AppHelpers {
  AppHelpers._();

  /// تنسيق السعر مع العملة
  static String formatPrice(double price) {
    return '${price.toStringAsFixed(2)} ج.م';
  }

  /// تنسيق السعر بدون عملة
  static String formatPriceWithoutCurrency(double price) {
    return price.toStringAsFixed(2);
  }

  /// حساب المجموع الكلي لسلة التسوق
  static double calculateTotal(List<Map<String, dynamic>> items) {
    return items.fold(
      0.0,
      (total, item) =>
          total + (item['price'] as double) * (item['quantity'] as int),
    );
  }

  /// إظهار SnackBar
  static void showSnackBar(
    BuildContext context, {
    required String message,
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppTheme.errorColor : null,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  /// إظهار Dialog تأكيد
  static Future<bool?> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'تأكيد',
    String cancelText = 'إلغاء',
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: isDestructive
                ? TextButton.styleFrom(foregroundColor: AppTheme.errorColor)
                : null,
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  /// إظهار Dialog خطأ
  static void showErrorDialog(
    BuildContext context, {
    required String message,
    String title = 'خطأ',
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.error_outline, color: AppTheme.errorColor),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }

  /// التحقق من اتصال الإنترنت (نسخة مبسطة)
  static bool isNetworkError(dynamic error) {
    final errorString = error.toString().toLowerCase();
    return errorString.contains('socket') ||
        errorString.contains('network') ||
        errorString.contains('connection') ||
        errorString.contains('timeout');
  }

  /// تحويل حالة الطلب للنص العربي
  static String getOrderStatusText(String status) {
    return AppConstants.orderStatusArabic[status] ?? status;
  }

  /// لون حالة الطلب
  static Color getOrderStatusColor(String status) {
    switch (status) {
      case AppConstants.orderStatusPending:
        return const Color(0xFFFF9800);
      case AppConstants.orderStatusConfirmed:
        return const Color(0xFF2196F3);
      case AppConstants.orderStatusPreparing:
        return const Color(0xFF9C27B0);
      case AppConstants.orderStatusReady:
        return const Color(0xFF4CAF50);
      case AppConstants.orderStatusDelivered:
        return const Color(0xFF2E7D32);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  /// أيقونة حالة الطلب
  static IconData getOrderStatusIcon(String status) {
    switch (status) {
      case AppConstants.orderStatusPending:
        return Icons.schedule;
      case AppConstants.orderStatusConfirmed:
        return Icons.check_circle_outline;
      case AppConstants.orderStatusPreparing:
        return Icons.restaurant;
      case AppConstants.orderStatusReady:
        return Icons.shopping_bag;
      case AppConstants.orderStatusDelivered:
        return Icons.done_all;
      default:
        return Icons.help_outline;
    }
  }

  /// اختصار النص إذا كان طويلاً
  static String truncateText(String text, {int maxLength = 50}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// تأخير زمني
  static Future<void> delay(Duration duration) {
    return Future.delayed(duration);
  }
}
