/// أدوات التحقق - Validators
/// يحتوي على دوال التحقق من صحة المدخلات
class Validators {
  Validators._();

  /// التحقق من حقل مطلوب
  static String? required(String? value, [String fieldName = 'هذا الحقل']) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName مطلوب';
    }
    return null;
  }

  /// التحقق من الاسم
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الاسم مطلوب';
    }
    if (value.trim().length < 2) {
      return 'الاسم يجب أن يكون حرفين على الأقل';
    }
    if (value.trim().length > 100) {
      return 'الاسم يجب أن يكون أقل من 100 حرف';
    }
    return null;
  }

  /// التحقق من رقم الهاتف
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    // إزالة المسافات والشرطات
    final cleaned = value.replaceAll(RegExp(r'[\s\-]'), '');
    // قبول أرقام مصرية أو سعودية أو إماراتية كأمثلة
    if (!RegExp(r'^(\+?2)?01[0-9]{9}$').hasMatch(cleaned) &&
        !RegExp(r'^(\+?966)?5[0-9]{8}$').hasMatch(cleaned) &&
        !RegExp(r'^(\+?971)?5[0-9]{8}$').hasMatch(cleaned) &&
        !RegExp(r'^[0-9]{8,15}$').hasMatch(cleaned)) {
      return 'رقم الهاتف غير صحيح';
    }
    return null;
  }

  /// التحقق من العنوان
  static String? address(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'العنوان مطلوب';
    }
    if (value.trim().length < 5) {
      return 'العنوان يجب أن يكون 5 أحرف على الأقل';
    }
    return null;
  }

  /// التحقق من السعر
  static String? price(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'السعر مطلوب';
    }
    final priceValue = double.tryParse(value);
    if (priceValue == null) {
      return 'السعر يجب أن يكون رقماً';
    }
    if (priceValue <= 0) {
      return 'السعر يجب أن يكون أكبر من صفر';
    }
    if (priceValue > 999999) {
      return 'السعر كبير جداً';
    }
    return null;
  }

  /// التحقق من الكمية
  static String? stock(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الكمية مطلوبة';
    }
    final stockValue = int.tryParse(value);
    if (stockValue == null) {
      return 'الكمية يجب أن تكون رقماً صحيحاً';
    }
    if (stockValue < 0) {
      return 'الكمية لا يمكن أن تكون سالبة';
    }
    return null;
  }

  /// التحقق من الوصف
  static String? description(String? value) {
    if (value != null && value.length > 500) {
      return 'الوصف يجب أن يكون أقل من 500 حرف';
    }
    return null;
  }

  /// التحقق من عدة حقول معاً
  static bool validateAll(List<String?> Function() validators) {
    for (final result in validators()) {
      if (result != null) return false;
    }
    return true;
  }
}
