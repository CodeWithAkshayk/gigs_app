import 'package:ezgigs/core/api/api_service.dart';
import 'package:ezgigs/core/services/session_manager.dart';
import 'package:ezgigs/core/util/validators.dart';
import 'package:flutter/material.dart' show ChangeNotifier;

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  bool isInitializing = true;
  bool isLoading = false;
  bool isLoggedIn = false;
  String? errorMessage;
  String? token;

  Future<void> init() async {
    try {
      isLoggedIn = await SessionManager.isLoggedIn();
    } finally {
      isInitializing = false;
      notifyListeners();
    }
  }

  Future<bool> loginWithEmail({
    required String email,
    required String password,
  }) async {
    errorMessage = Validators.email(email) ?? Validators.password(password);

    if (errorMessage != null) {
      notifyListeners();
      return false;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.login(
        email: email,
        password: password,
      );

      token = response['token'] as String?;

      await SessionManager.setLoggedIn(true);
      isLoggedIn = true;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await SessionManager.logout();
    token = null;
    isLoggedIn = false;
    errorMessage = null;
    notifyListeners();
  }
}
