import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/welcome/welcome_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/product_detail/product_detail_screen.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/checkout/checkout_screen.dart';
import '../screens/admin/admin_login_screen.dart';
import '../screens/admin/admin_screen.dart';
import '../screens/admin/add_product_screen.dart';
import '../screens/admin/edit_product_screen.dart';
import '../screens/orders/orders_screen.dart';

/// مسارات التطبيق - Application Routes
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String home = '/home';
  static const String productDetail = '/product/:id';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String admin = '/admin';
  static const String adminLogin = '/admin-login';
  static const String addProduct = '/admin/add-product';
  static const String editProduct = '/admin/edit-product/:id';
  static const String orders = '/orders';

  static const String splashName = 'splash';
  static const String welcomeName = 'welcome';
  static const String homeName = 'home';
  static const String productDetailName = 'product-detail';
  static const String cartName = 'cart';
  static const String checkoutName = 'checkout';
  static const String adminLoginName = 'admin-login';
  static const String adminName = 'admin';
  static const String addProductName = 'add-product';
  static const String editProductName = 'edit-product';
  static const String ordersName = 'orders';

  /// إنشاء GoRouter الرئيسي
  ///
  /// [authProvider] مطلوب لحماية مسارات لوحة الإدارة (/admin وما تحته):
  /// أي محاولة وصول بدون تسجيل دخول مدير يتم تحويلها تلقائياً
  /// لشاشة تسجيل الدخول (adminLogin).
  static GoRouter createRouter({
    required GlobalKey<NavigatorState> navigatorKey,
    required AuthProvider authProvider,
    String initialLocation = splash,
  }) {
    return GoRouter(
      navigatorKey: navigatorKey,
      initialLocation: initialLocation,
      debugLogDiagnostics: true,
      // يعيد تقييم redirect تلقائياً عند تغيّر حالة تسجيل الدخول
      // (مثلاً لو المدير سجّل خروجه وهو داخل لوحة الإدارة)
      refreshListenable: authProvider,
      redirect: (context, state) {
        final path = state.matchedLocation;
        final isAdminArea = path == admin || path.startsWith('$admin/');
        final isLoggedIn = authProvider.isAdmin;

        // محاولة دخول لوحة الإدارة بدون تسجيل دخول → تحويل لشاشة الدخول
        if (isAdminArea && !isLoggedIn) {
          return adminLogin;
        }
        // مسجّل دخول بالفعل ويحاول فتح شاشة الدخول → تحويل مباشرة للوحة
        if (path == adminLogin && isLoggedIn) {
          return admin;
        }
        return null;
      },
      routes: [
        GoRoute(
          name: splashName,
          path: splash,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          name: welcomeName,
          path: welcome,
          builder: (context, state) => const WelcomeScreen(),
        ),
        GoRoute(
          name: adminLoginName,
          path: adminLogin,
          builder: (context, state) => const AdminLoginScreen(),
        ),
        GoRoute(
          name: homeName,
          path: home,
          builder: (context, state) => const HomeScreen(),
          routes: [
            GoRoute(
              name: productDetailName,
              path: 'product/:id',
              builder: (context, state) {
                final productId = state.pathParameters['id'] ?? '';
                return ProductDetailScreen(productId: productId);
              },
            ),
            GoRoute(
              name: cartName,
              path: 'cart',
              builder: (context, state) => const CartScreen(),
            ),
            GoRoute(
              name: checkoutName,
              path: 'checkout',
              builder: (context, state) => const CheckoutScreen(),
            ),
            GoRoute(
              name: ordersName,
              path: 'orders',
              builder: (context, state) => const OrdersScreen(),
            ),
          ],
        ),
        GoRoute(
          name: adminName,
          path: admin,
          builder: (context, state) => const AdminScreen(),
          routes: [
            GoRoute(
              name: addProductName,
              path: 'add-product',
              builder: (context, state) => const AddProductScreen(),
            ),
            GoRoute(
              name: editProductName,
              path: 'edit-product/:id',
              builder: (context, state) {
                final productId = state.pathParameters['id'] ?? '';
                return EditProductScreen(productId: productId);
              },
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('الصفحة غير موجودة')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Color(0xFFD32F2F)),
              const SizedBox(height: 16),
              Text('الصفحة غير موجودة',
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text('المسار: ${state.matchedLocation}',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go(AppRoutes.home),
                child: const Text('العودة للرئيسية'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// إمتدادات لـ BuildContext لتسهيل التنقل
extension NavigationExtensions on BuildContext {
  void goToWelcome() => go(AppRoutes.welcome);
  void goToHome() => go(AppRoutes.home);
  void goToProductDetail(String productId) =>
      go('${AppRoutes.home}/product/$productId');
  void goToCart() => go('${AppRoutes.home}/cart');
  void goToCheckout() => go('${AppRoutes.home}/checkout');
  void goToAdmin() => go(AppRoutes.admin);
  void goToAddProduct() => go('${AppRoutes.admin}/add-product');
  void goToEditProduct(String productId) =>
      go('${AppRoutes.admin}/edit-product/$productId');
  void goToOrders() => go('${AppRoutes.home}/orders');
}
