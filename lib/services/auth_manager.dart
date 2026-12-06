import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../repositories/auth_repository.dart';

class AuthManager extends ChangeNotifier {
  final AuthRepository _authRepository;

  StreamSubscription<User?>? _authSubscription;

  User? _currentUser;
  bool _isLoading = false;
  bool _isInitialized = false;
  String? _errorMessage;

  AuthManager(this._authRepository) {
    _currentUser = _authRepository.currentUser;

    _authSubscription = _authRepository.authStateChanges.listen(
      (user) {
        _currentUser = user;
        _isInitialized = true;
        notifyListeners();
      },
    );
  }

  User? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null;

  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;

  String? get errorMessage => _errorMessage;

  Future<bool> signUp({
    required String email,
    required String password,
  }) async {
    return _executeAuth(() async {
      await _authRepository.signUp(
        email: email,
        password: password,
      );
    });
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    return _executeAuth(() async {
      await _authRepository.signIn(
        email: email,
        password: password,
      );
    });
  }

  Future<bool> signOut() async {
  _setLoading(true);

  try {
    await _authRepository.signOut();
    _errorMessage = null;
    return true;
  } on FirebaseAuthException catch (error) {
    _errorMessage = error.message ?? 'حدث خطأ أثناء تسجيل الخروج';
    return false;
  } catch (_) {
    _errorMessage = 'حدث خطأ غير متوقع';
    return false;
  } finally {
    _setLoading(false);
  }
}

  Future<bool> _executeAuth(
    Future<void> Function() action,
  ) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      await action();

      _currentUser = _authRepository.currentUser;
      notifyListeners();

      return true;
    } on FirebaseAuthException catch (error) {
      _errorMessage = _mapFirebaseError(error.code);
      return false;
    } catch (_) {
      _errorMessage = 'حدث خطأ غير متوقع، حاول مرة أخرى';
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'هذا البريد الإلكتروني مستخدم بالفعل';

      case 'invalid-email':
        return 'البريد الإلكتروني غير صالح';

      case 'weak-password':
        return 'كلمة المرور ضعيفة';

      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة';

      case 'user-disabled':
        return 'تم تعطيل هذا الحساب';

      case 'network-request-failed':
        return 'تحقق من اتصال الإنترنت';

      case 'too-many-requests':
        return 'محاولات كثيرة، حاول لاحقاً';

      default:
        return 'تعذّر إتمام العملية، حاول مرة أخرى';
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}