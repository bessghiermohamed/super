import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

/// خدمة التخزين المحلي - Local Storage Service
/// تدير حفظ واسترجاع البيانات باستخدام SharedPreferences
class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  // === بيانات العميل ===

  /// حفظ اسم العميل
  Future<void> saveCustomerName(String name) async {
    await _prefs.setString(AppConstants.customerNameKey, name);
  }

  /// استرجاع اسم العميل
  String? getCustomerName() {
    return _prefs.getString(AppConstants.customerNameKey);
  }

  /// حفظ رقم هاتف العميل
  Future<void> saveCustomerPhone(String phone) async {
    await _prefs.setString(AppConstants.customerPhoneKey, phone);
  }

  /// استرجاع رقم هاتف العميل
  String? getCustomerPhone() {
    return _prefs.getString(AppConstants.customerPhoneKey);
  }

  /// حفظ عنوان العميل
  Future<void> saveCustomerAddress(String address) async {
    await _prefs.setString(AppConstants.customerAddressKey, address);
  }

  /// استرجاع عنوان العميل
  String? getCustomerAddress() {
    return _prefs.getString(AppConstants.customerAddressKey);
  }

  /// حفظ ملاحظات العميل
  Future<void> saveCustomerNotes(String notes) async {
    await _prefs.setString(AppConstants.customerNotesKey, notes);
  }

  /// استرجاع ملاحظات العميل
  String? getCustomerNotes() {
    return _prefs.getString(AppConstants.customerNotesKey);
  }

  // === بيانات السلة ===

  /// حفظ عناصر السلة كـ JSON
  Future<void> saveCartItems(String cartJson) async {
    await _prefs.setString(AppConstants.cartKey, cartJson);
  }

  /// استرجاع عناصر السلة
  String? getCartItems() {
    return _prefs.getString(AppConstants.cartKey);
  }

  /// حذف بيانات السلة
  Future<void> clearCartItems() async {
    await _prefs.remove(AppConstants.cartKey);
  }

  // === إعدادات عامة ===

  /// هل هو أول تشغيل؟
  bool isFirstLaunch() {
    return _prefs.getBool(AppConstants.isFirstLaunchKey) ?? true;
  }

  /// تحديد أن التطبيق تم تشغيله مسبقاً
  Future<void> setFirstLaunchDone() async {
    await _prefs.setBool(AppConstants.isFirstLaunchKey, false);
  }

  /// حذف جميع البيانات المحفوظة
  Future<void> clearAll() async {
    await _prefs.clear();
  }

  /// حفظ بيانات العميل دفعة واحدة
  Future<void> saveCustomerData({
    required String name,
    required String phone,
    required String address,
    String? notes,
  }) async {
    await Future.wait([
      saveCustomerName(name),
      saveCustomerPhone(phone),
      saveCustomerAddress(address),
      if (notes != null) saveCustomerNotes(notes),
    ]);
  }

  /// استرجاع بيانات العميل كخريطة
  Map<String, String?> getCustomerData() {
    return {
      'name': getCustomerName(),
      'phone': getCustomerPhone(),
      'address': getCustomerAddress(),
      'notes': getCustomerNotes(),
    };
  }
}
