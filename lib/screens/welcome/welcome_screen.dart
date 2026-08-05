import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';

/// شاشة الترحيب - Welcome Screen
/// تعرض اسم التطبيق وأزرار الدخول
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              const Spacer(flex: 2),
              // شعار التطبيق
              _buildLogo(context),
              const Spacer(flex: 3),
              // أزرار الدخول
              _buildButtons(context),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  /// نقطة الدخول المخفية للوحة الإدارة:
  /// ضغطة مطوّلة على شعار التطبيق تفتح شاشة تسجيل دخول المدير.
  /// لا يوجد أي إشارة بصرية تدل المستخدم العادي على وجود هذه الميزة.
  void _openAdminLogin(BuildContext context) {
    HapticFeedback.mediumImpact();
    context.push('/admin-login');
  }

  Widget _buildLogo(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onLongPress: () => _openAdminLogin(context),
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.shopping_cart,
              size: 50,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          AppConstants.appName,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: AppTheme.textColor,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'اطلب وحنا نوصللك',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 18,
            color: AppTheme.textSecondaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        // زر دخول كضيف
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () => context.go('/home'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_outline, size: 22),
                SizedBox(width: 8),
                Text(
                  'دخول كضيف',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        // ملاحظة: تم إزالة زر "لوحة الإدارة" من هنا عمداً.
        // المستخدم العادي/الضيف لا يرى ولا يعرف بوجود لوحة إدارة إطلاقاً.
        // الوصول إليها فقط عبر ضغطة مطوّلة على شعار التطبيق بالأعلى
        // (انظر _openAdminLogin أعلاه).
      ],
    );
  }
}
