import 'package:flutter/foundation.dart';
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

  Future<bool> login(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final token = await ApiClient.instance.login(
        email: email,
        password: password,
      );
      _token = token;
      _email = email;
      _loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(
      String name,
      String email,
      String password, {
        String? phone,
        String? gender,
        DateTime? dob,
      }) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await ApiClient.instance.register(
        name: name,
        email: email,
        password: password,
        phone: phone,
        gender: gender,
        dob: dob,
      );
      _email = email;
      _loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _token = null;
    _email = null;
    ApiClient.instance.logout();
    notifyListeners();
  }
}
