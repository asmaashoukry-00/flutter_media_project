import 'package:flutter/material.dart';
import 'package:flutter_task_social_media/models/user_model.dart';
import 'package:flutter_task_social_media/services/auth_service.dart';
import 'package:flutter_task_social_media/services/auth_storage.dart';

enum UserStatus { initial, loading, loaded, error }

class UserProvider with ChangeNotifier {
  UserStatus _status = UserStatus.initial;
  User? _user;
  String? _errorMessage;

  // Getters
  UserStatus get status => _status;
  User? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == UserStatus.loading;
  bool get hasError => _status == UserStatus.error;

  // Load current user
  Future<void> loadCurrentUser() async {
    _status = UserStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await AuthStorage.getToken();
      if (token != null) {
        final user = await AuthService.getCurrentUser(token);
        if (user != null) {
          _user = user;
          _status = UserStatus.loaded;
        } else {
          _errorMessage = 'Failed to load user data';
          _status = UserStatus.error;
        }
      } else {
        _errorMessage = 'No authentication token found';
        _status = UserStatus.error;
      }
    } catch (e) {
      _errorMessage = 'Failed to load user profile';
      _status = UserStatus.error;
      print('Error loading user: $e');
    }

    notifyListeners();
  }

  // Refresh user data
  Future<void> refreshUser() async {
    if (_user != null) {
      await loadCurrentUser();
    }
  }

  // Update user (for future use)
  void updateUser(User updatedUser) {
    _user = updatedUser;
    notifyListeners();
  }

  // Clear user data
  void clearUser() {
    _user = null;
    _status = UserStatus.initial;
    _errorMessage = null;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}