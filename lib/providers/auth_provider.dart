import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/constants.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final SharedPreferences _prefs;
  final ApiService _apiService = ApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  User? _user;
  bool _isLoading = true;
  String? _error;

  AuthProvider(this._prefs) {
    _apiService.initialize();
    _loadUser();
  }

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;
  String? get error => _error;

  Future<void> _loadUser() async {
    _isLoading = true;
    notifyListeners();

    try {
      final userJson = _prefs.getString(StorageKeys.user);
      final token = await _storage.read(key: StorageKeys.accessToken);

      if (userJson != null && token != null) {
        _user = User.fromJson(json.decode(userJson));
        // Refresh user profile
        try {
          _user = await _apiService.getProfile();
          await _saveUser(_user!);
        } catch (e) {
          // Keep cached user if refresh fails
        }
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );

      await _saveTokens(response['token'], response['refreshToken']);
      _user = User.fromJson(response['user']);
      await _saveUser(_user!);

      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.login(
        email: email,
        password: password,
      );

      await _saveTokens(response['token'], response['refreshToken']);
      _user = User.fromJson(response['user']);
      await _saveUser(_user!);

      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _apiService.logout();
    _user = null;
    _error = null;
    await _prefs.remove(StorageKeys.user);
    notifyListeners();
  }

  Future<bool> updateProfile({
    String? firstName,
    String? lastName,
    String? userName,
  }) async {
    _error = null;
    notifyListeners();

    try {
      _user = await _apiService.updateProfile(
        firstName: firstName,
        lastName: lastName,
        userName: userName,
      );
      await _saveUser(_user!);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> _saveTokens(String accessToken, String refreshToken) async {
    await _storage.write(key: StorageKeys.accessToken, value: accessToken);
    await _storage.write(key: StorageKeys.refreshToken, value: refreshToken);
  }

  Future<void> _saveUser(User user) async {
    await _prefs.setString(StorageKeys.user, json.encode(user.toJson()));
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
