import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'config/firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'services/auth_service.dart';
import 'services/storage_service.dart';
import 'utils/theme.dart';
import 'utils/routes.dart';

/// نقطة البداية الرئيسية للتطبيق
void main() async {
  // التأكد من تهيئة Flutter Engine
  WidgetsFlutterBinding.ensureInitialized();

  // قفل اتجاه الشاشة (عمودي فقط)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ضبط شريط الحالة
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppTheme.primaryColor,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  // تهيئة Firebase
  // ⚠️ ما زالت القيم في lib/config/firebase_options.dart وهمية حتى تشغّل
  // flutterfire configure بمشروعك الحقيقي. التطبيق لن ينهار حتى وقتها،
  // لكن أي عملية Auth/Firestore/Storage فعلية ستفشل حتى يتم الربط.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('⚠️ فشلت تهيئة Firebase (متوقع قبل flutterfire configure): $e');
  }

  // تهيئة SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();

  // تهيئة خدمة التخزين المحلي
  final storageService = StorageService(sharedPreferences);

  // تهيئة المصادقة (لدخول المدير فقط)
  final authProvider = AuthProvider(authService: AuthService());

  // إنشاء الراوتر مرة واحدة قبل تشغيل التطبيق
  final navigatorKey = GlobalKey<NavigatorState>();
  final router = AppRoutes.createRouter(
    navigatorKey: navigatorKey,
    authProvider: authProvider,
    initialLocation: AppRoutes.splash,
  );

  // ضبط ErrorWidget للـ Release Mode
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'حدث خطأ غير متوقع',
                style: TextStyle(fontSize: 16, fontFamily: 'Cairo'),
              ),
              const SizedBox(height: 8),
              Text(
                details.exceptionAsString(),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  };

  // تشغيل التطبيق
  runApp(
    SuperMarketApp(
      storageService: storageService,
      authProvider: authProvider,
      router: router,
    ),
  );
}

/// التطبيق الرئيسي
class SuperMarketApp extends StatelessWidget {
  final StorageService storageService;
  final AuthProvider authProvider;
  final GoRouter router;

  const SuperMarketApp({
    super.key,
    required this.storageService,
    required this.authProvider,
    required this.router,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // خدمة التخزين المحلي
        Provider<StorageService>.value(value: storageService),

        // مزود المصادقة (دخول المدير)
        ChangeNotifierProvider<AuthProvider>.value(value: authProvider),

        // Product Provider
        ChangeNotifierProvider(
          create: (context) => ProductProvider(
            storageService: storageService,
          ),
        ),

        // Cart Provider
        ChangeNotifierProvider(
          create: (context) => CartProvider(
            storageService: storageService,
          ),
        ),

        // Order Provider
        ChangeNotifierProvider(
          create: (context) => OrderProvider(
            storageService: storageService,
          ),
        ),
      ],
      child: MaterialApp.router(
        // عنوان التطبيق
        title: 'سوبر ماركت',

        // التصميم
        theme: AppTheme.lightTheme,

        // دعم RTL والترجمة العربية
        locale: const Locale('ar', 'EG'),
        supportedLocales: const [
          Locale('ar', 'EG'),
          Locale('en', 'US'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        // اتجاه النص من اليمين لليسار
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child ?? const SizedBox.shrink(),
          );
        },

        // GoRouter
        routerConfig: router,

        // إيقاف شعار Debug
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
