import 'package:flutter/material.dart';
import 'package:flutter_task_social_media/models/user_model.dart';
import 'package:flutter_task_social_media/services/auth_service.dart';
import 'package:flutter_task_social_media/services/auth_storage.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider with ChangeNotifier {
  AuthStatus _status = AuthStatus.initial;
  User? _user;
  String? _token;
  String? _errorMessage;

  // Getters
  AuthStatus get status => _status;
  User? get user => _user;
  String? get token => _token;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _status == AuthStatus.authenticated;
  bool get isLoading => _status == AuthStatus.loading;

  // Initialize auth state
  Future<void> initializeAuth() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      final token = await AuthStorage.getToken();
      if (token != null) {
        _token = token;
        final user = await AuthService.getCurrentUser(token);
        if (user != null) {
          _user = user;
          _status = AuthStatus.authenticated;
        } else {
          await AuthStorage.clearTokens();
          _status = AuthStatus.unauthenticated;
        }
      } else {
        _status = AuthStatus.unauthenticated;
      }
    } catch (e) {
      _errorMessage = 'Failed to initialize authentication';
      _status = AuthStatus.error;
      print('Auth initialization error: $e');
    }

    notifyListeners();
  }

  // Login
  Future<bool> login(String username, String password) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await AuthService.login(username, password);
      if (result != null) {
        final token = result['accessToken'] as String?;
        final refreshToken = result['refreshToken'] as String?;

        if (token != null && refreshToken != null) {
          await AuthStorage.saveTokens(token, refreshToken);
          _token = token;

          // Get user details
          final user = await AuthService.getCurrentUser(token);
          if (user != null) {
            _user = user;
            _status = AuthStatus.authenticated;
            notifyListeners();
            return true;
          }
        }
      }

      _errorMessage = 'Invalid credentials';
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Login failed. Please try again.';
      _status = AuthStatus.error;
      notifyListeners();
      print('Login error: $e');
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    await AuthStorage.clearTokens();
    _user = null;
    _token = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  // Refresh user data
  Future<void> refreshUser() async {
    if (_token != null) {
      try {
        final user = await AuthService.getCurrentUser(_token!);
        if (user != null) {
          _user = user;
          notifyListeners();
        }
      } catch (e) {
        print('Error refreshing user: $e');
      }
    }
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}