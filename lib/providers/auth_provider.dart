import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

/// مزود المصادقة - Auth Provider
/// يدير حالة تسجيل دخول المدير في كل التطبيق
class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  late final StreamSubscription<User?> _authSubscription;

  AuthProvider({required AuthService authService})
      : _authService = authService {
    // نستمع لتغيّرات حالة تسجيل الدخول (مثلاً لو انتهت الجلسة)
    _authSubscription = _authService.authStateChanges.listen((user) {
      _isAdmin = user != null;
      notifyListeners();
    });
  }

  bool _isAdmin = false;
  bool _isLoading = false;
  String? _errorMessage;

  /// هل يوجد مدير مسجّل دخوله حالياً؟
  bool get isAdmin => _isAdmin;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// تسجيل دخول المدير
  /// يُرجع true عند النجاح
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.signIn(email: email, password: password);
      _isAdmin = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = AuthService.getErrorMessage(e);
      _isLoading = false;
      _isAdmin = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'حدث خطأ غير متوقع';
      _isLoading = false;
      _isAdmin = false;
      notifyListeners();
      return false;
    }
  }

  /// تسجيل خروج المدير
  Future<void> signOut() async {
    await _authService.signOut();
    _isAdmin = false;
    notifyListeners();
  }

  /// مسح رسالة الخطأ
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    super.dispose();
  }
}
