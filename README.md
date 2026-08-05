# 🛒 تطبيق سوبر ماركت - SuperMarket App

تطبيق طلبات سوبرماركت احترافي مبني بـ Flutter مع دعم كامل للغة العربية وRTL.

---

## ✨ الميزات

- **شاشة بداية** مع شعار متحرك
- **شاشة ترحيب** مع دخول كضيف ولوحة إدارة
- **الصفحة الرئيسية** مع بحث وتصنيفات وشبكة منتجات
- **تفاصيل المنتج** مع اختيار الكمية
- **سلة التسوق** مع تعديل الكميات والحذف
- **إتمام الطلب** مع حفظ بيانات العميل
- **لوحة الإدارة** لإضافة/تعديل/حذف المنتجات
- **تتبع الطلبات** مع حالات متعددة
- **تخزين محلي** للسلة وبيانات العميل
- **دعم RTL كامل** مع خط Cairo العربي
- **Material 3** مع تصميم عصري

---

## 🛠️ التقنيات

| التقنية | الاستخدام |
|---------|-----------|
| Flutter 3.44.8 | إطار العمل الرئيسي |
| Dart 3.12.2 | لغة البرمجة مع Null Safety |
| Provider 6.1 | إدارة الحالة |
| go_router 14.8 | التنقل |
| SharedPreferences | التخزين المحلي |
| Firebase Core/Firestore/Storage | قاعدة البيانات والصور |
| cached_network_image | تحميل الصور |
| Cairo Font | الخط العربي |

---

## 🚀 التشغيل

### المتطلبات
- Flutter SDK 3.x+
- Dart SDK 3.12+
- Android Studio / VS Code

### خطوات التشغيل

```bash
# 1. استنساخ المشروع
git clone <repo-url>
cd supermarket_app

# 2. تثبيت الحزم
flutter pub get

# 3. تشغيل التطبيق
flutter run

# 4. تشغيل الاختبارات
flutter test
```

---

## 📁 هيكل المشروع

```
lib/
├── models/          # نماذج البيانات (Product, CartItem, Order, Category)
├── providers/       # إدارة الحالة (ProductProvider, CartProvider, OrderProvider)
├── screens/         # الشاشات
│   ├── splash/      # شاشة البداية
│   ├── welcome/     # شاشة الترحيب
│   ├── home/        # الصفحة الرئيسية
│   ├── product_detail/  # تفاصيل المنتج
│   ├── cart/        # سلة التسوق
│   ├── checkout/    # إتمام الطلب
│   ├── admin/       # لوحة الإدارة
│   └── orders/      # الطلبات
├── widgets/         # Widgets قابلة لإعادة الاستخدام
├── services/        # الخدمات (Firebase, MockData, Storage)
├── utils/           # أدوات مساعدة (Constants, Theme, Helpers, Validators, Routes)
└── config/          # إعدادات Firebase
```

---

## 🔥 إعداد Firebase

### 1. إنشاء مشروع Firebase
1. اذهب لـ [Firebase Console](https://console.firebase.google.com)
2. أنشئ مشروعاً جديداً
3. فعّل Firestore Database
4. فعّل Storage

### 2. ربط التطبيق بـ Firebase
```bash
# تثبيت FlutterFire CLI
dart pub global activate flutterfire_cli

# تهيئة المشروع
flutterfire configure

# هذا سينشئ ملف lib/config/firebase_options.dart بالإعدادات الحقيقية
```

### 3. تحديث main.dart
أزل التعليقات من `FirebaseService.initialize()` في `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.initialize(); // أزل التعليق
  // ...
}
```

### 4. نشر قواعد الأمان
انسخ محتوى `firestore_simple.rules` إلى Firebase Console > Firestore > Rules.

---

## 📱 إنشاء APK / AAB

```bash
# APK للاختبار
flutter build apk --release

# AAB للنشر على Google Play
flutter build appbundle --release

# الملفات ستكون في:
# build/app/outputs/flutter-apk/app-release.apk
# build/app/outputs/bundle/release/app-release.aab
```

---

## 🧪 الاختبارات

```bash
# تشغيل جميع الاختبارات
flutter test

# تشغيل اختبارات محددة
flutter test test/unit/cart_provider_test.dart
flutter test test/unit/product_provider_test.dart

# تشغيل مع تغطية
flutter test --coverage
```

---

## 🎨 نظام الألوان

| اللون | الكود | الاستخدام |
|-------|-------|-----------|
| أخضر غامق | #2E7D32 | الرئيسي |
| أخضر فاتح | #4CAF50 | الثانوي |
| أبيض | #FFFFFF | الخلفية |
| رمادي فاتح | #F5F5F5 | السطح |
| أحمر | #D32F2F | الأخطاء |
| أسود | #1A1A1A | النصوص |

---

## 📝 دليل المطور

### إضافة شاشة جديدة
1. أنشئ ملف الشاشة في `lib/screens/<name>/`
2. أضف المسار في `lib/utils/routes.dart`
3. أضف استيراد الشاشة في routes.dart
4. استخدم `context.go('/path')` للتنقل

### إضافة منتج للسلة برمجياً
```dart
context.read<CartProvider>().addItem(
  productId: 'p1',
  name: 'طماطم',
  price: 12.50,
  image: 'https://...',
  quantity: 2,
);
```

### إضافة مزود جديد
1. أنشئ المزود في `lib/providers/`
2. أضفه في `MultiProvider` في `main.dart`
3. استخدم `context.read<T>()` أو `context.watch<T>()`

---

## ⚠️ ملاحظات الإنتاج

- [ ] استبدال Mock Data بـ Firestore
- [ ] إضافة مصادقة المستخدمين (Firebase Auth)
- [ ] تكوين Firebase App Check
- [ ] إضافة تحليلات (Firebase Analytics)
- [ ] تكوين إشعارات الدفع
- [ ] ضغط الصور عند الرفع
- [ ] إضافة CI/CD pipeline
- [ ] اختبار على أجهزة حقيقية متعددة
