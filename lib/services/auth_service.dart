import 'package:firebase_auth/firebase_auth.dart';

/// خدمة المصادقة - Auth Service
/// تدير تسجيل دخول/خروج المدير عبر Firebase Auth
///
/// ملاحظة: هذا التطبيق يفترض وجود حساب مدير واحد فقط
/// (تم إنشاؤه يدوياً من Firebase Console > Authentication > Users).
/// أي حساب يسجّل دخوله بنجاح يُعتبر "مديراً" — لذلك لا يوجد تسجيل
/// حساب جديد (Sign Up) داخل التطبيق نفسه، لتفادي فتح الباب لأي شخص.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// تيار حالة تسجيل الدخول (null = غير مسجّل، User = مسجّل دخول)
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// المستخدم الحالي (إن وُجد)
  User? get currentUser => _auth.currentUser;

  /// هل يوجد مدير مسجّل دخوله حالياً؟
  bool get isSignedIn => _auth.currentUser != null;

  /// تسجيل دخول المدير بالبريد الإلكتروني وكلمة المرور
  /// يرمي [FirebaseAuthException] عند الفشل مع رسالة مناسبة
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// تسجيل الخروج
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// تحويل أخطاء Firebase Auth لرسائل عربية مفهومة
  static String getErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'invalid-credential':
      case 'wrong-password':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      case 'invalid-email':
        return 'صيغة البريد الإلكتروني غير صحيحة';
      case 'user-disabled':
        return 'هذا الحساب معطّل';
      case 'too-many-requests':
        return 'محاولات كثيرة جداً، حاول لاحقاً';
      case 'network-request-failed':
        return 'تحقق من اتصال الإنترنت';
      default:
        return 'حدث خطأ أثناء تسجيل الدخول';
    }
  }
}
