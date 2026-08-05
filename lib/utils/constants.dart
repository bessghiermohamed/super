/// ثوابت التطبيق - Application Constants
/// يحتوي على جميع القيم الثابتة المستخدمة في التطبيق
class AppConstants {
  AppConstants._();

  // === معلومات التطبيق ===
  static const String appName = 'سوبر ماركت';
  static const String appNameEn = 'SuperMarket';
  static const String appVersion = '1.0.0';

  // === مسارات Firestore ===
  static const String productsCollection = 'products';
  static const String ordersCollection = 'orders';
  static const String categoriesCollection = 'categories';

  // === مفاتيح SharedPreferences ===
  static const String cartKey = 'cart_items';
  static const String customerNameKey = 'customer_name';
  static const String customerPhoneKey = 'customer_phone';
  static const String customerAddressKey = 'customer_address';
  static const String customerNotesKey = 'customer_notes';
  static const String isFirstLaunchKey = 'is_first_launch';

  // === مدة شاشة البداية ===
  static const Duration splashDuration = Duration(seconds: 2);

  // === حدود الكمية ===
  static const int minQuantity = 1;
  static const int maxQuantity = 99;

  // === أحجام الصور ===
  static const int productImageWidth = 400;
  static const int productImageHeight = 400;
  static const int categoryImageSize = 100;

  // === أحجام الشبكة ===
  static const int productGridCrossAxisCount = 2;
  static const double productGridSpacing = 12.0;
  static const double productCardAspectRatio = 0.72;

  // === قيم التصميم ===
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXLarge = 24.0;

  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  static const double elevationSmall = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationLarge = 8.0;

  // === أحجام النصوص ===
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 20.0;
  static const double fontSizeXXLarge = 24.0;
  static const double fontSizeTitle = 28.0;

  // === مصدر الصور الافتراضية ===
  static const String imageBaseUrl = 'https://picsum.photos';

  /// إنشاء رابط صورة افتراضية
  static String defaultImageUrl(int id, {int width = 400, int height = 400}) {
    return '$imageBaseUrl/$width/$height?random=$id';
  }

  // === حالات الطلب ===
  static const String orderStatusPending = 'pending';
  static const String orderStatusConfirmed = 'confirmed';
  static const String orderStatusPreparing = 'preparing';
  static const String orderStatusReady = 'ready';
  static const String orderStatusDelivered = 'delivered';

  /// خريطة حالات الطلب بالعربية
  static const Map<String, String> orderStatusArabic = {
    orderStatusPending: 'قيد الانتظار',
    orderStatusConfirmed: 'مؤكد',
    orderStatusPreparing: 'قيد التحضير',
    orderStatusReady: 'جاهز',
    orderStatusDelivered: 'تم التسليم',
  };

  /// قائمة حالات الطلب
  static const List<String> orderStatuses = [
    orderStatusPending,
    orderStatusConfirmed,
    orderStatusPreparing,
    orderStatusReady,
    orderStatusDelivered,
  ];

  // === رسائل التطبيق ===
  static const String cartEmptyMessage = 'السلة فارغة';
  static const String productAddedMessage = 'تمت الإضافة للسلة';
  static const String orderPlacedMessage = 'تم تأكيد الطلب بنجاح';
  static const String deleteConfirmMessage = 'هل أنت متأكد من الحذف؟';
  static const String noProductsMessage = 'لا توجد منتجات';
  static const String noOrdersMessage = 'لا توجد طلبات';
  static const String searchHint = 'ابحث عن منتج...';
  static const String networkErrorMessage = 'خطأ في الاتصال بالشبكة';
  static const String genericErrorMessage = 'حدث خطأ غير متوقع';
  static const String loadingMessage = 'جاري التحميل...';
}
