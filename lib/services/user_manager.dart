import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';
import '../repositories/user_repository.dart';

class UserManager extends ChangeNotifier {
  final UserRepository _repository;

  UserManager(this._repository);

  UserProfile? _profile;
  bool _isLoading = false;
  bool _isSaving = false;
  Object? _error;

  UserProfile? get profile => _profile;

  bool get isLoading => _isLoading;

  bool get isSaving => _isSaving;

  Object? get error => _error;

  int _profileLoadVersion = 0;

 Future<void> loadProfile(String userId) async {
  final requestVersion = ++_profileLoadVersion;

  _isLoading = true;
  _error = null;
  notifyListeners();

  try {
    final profile = await _repository.getProfile(userId);

    if (requestVersion == _profileLoadVersion) {
      _profile = profile;
    }
  } catch (error, stackTrace) {
    if (requestVersion == _profileLoadVersion) {
      _error = error;
      debugPrint('Failed to load user profile: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  } finally {
    if (requestVersion == _profileLoadVersion) {
      _isLoading = false;
      notifyListeners();
    }
  }
}

void clearProfile() {
  _profileLoadVersion++;
  _profile = null;
  _error = null;
  _isLoading = false;
  notifyListeners();
}
  Future<void> saveProfile(UserProfile profile) async {
    _profileLoadVersion++;
      
    _isSaving = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.saveProfile(profile);
      _profile = profile;
    } catch (error, stackTrace) {
      _error = error;

      debugPrint('Failed to save user profile: $error');
      debugPrintStack(stackTrace: stackTrace);

      rethrow;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}