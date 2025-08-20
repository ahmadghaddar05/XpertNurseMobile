import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'apiClient.dart';

class AuthController with ChangeNotifier {
  AuthController._();
  static final AuthController instance = AuthController._();

  bool _loading = false;
  String? _token;
  String? _error;
  String? _email;

  bool get isLoading => _loading;
  String? get token => _token;
  String? get error => _error;
  String? get currentUserEmail => _email;

  /// Try auto-login (load from SharedPreferences)
  Future<void> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString("auth_token");
    _email = prefs.getString("auth_email");

    if (_token != null && _email != null) {
      notifyListeners();
    }
  }

  /// Login with API
  Future<bool> login(String email, String password) async {
    _setLoading(true);

    try {
      final token = await ApiClient.instance.login(
        email: email,
        password: password,
      );

      _token = token;
      _email = email;

      // persist to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("auth_token", token);
      await prefs.setString("auth_email", email);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  /// Register new account
  Future<bool> register(String name, String email, String password,
      {String? phone}) async {
    _setLoading(true);

    try {
      await ApiClient.instance.register(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );

      _email = email;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("auth_email", email);

      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    _token = null;
    _email = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("auth_token");
    await prefs.remove("auth_email");

    ApiClient.instance.logout();
    notifyListeners();
  }

  // 🔽 Utility setters
  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    _loading = false;
    notifyListeners();
  }
}
