import 'package:flutter/foundation.dart';

/// Local fake auth store (no internet, works in-memory)
class LocalAuthStore {
  LocalAuthStore._();
  static final LocalAuthStore instance = LocalAuthStore._();

  final Map<String, Map<String, dynamic>> _users = {};
  String? _currentUserEmail;

  /// Register user
  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? gender,
    DateTime? dob,
  }) async {
    if (_users.containsKey(email)) {
      throw Exception("User already exists");
    }
    _users[email] = {
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
      'gender': gender,
      'dob': dob,
    };
    _currentUserEmail = email;
  }

  /// Login user
  Future<String> login({
    required String email,
    required String password,
  }) async {
    final user = _users[email];
    if (user == null) throw Exception("User not found");
    if (user['password'] != password) throw Exception("Invalid password");

    _currentUserEmail = email;
    return "fake-token-${DateTime.now().millisecondsSinceEpoch}";
  }

  void logout() => _currentUserEmail = null;
  String? get currentUserEmail => _currentUserEmail;

  /// ---------------- VITALS ----------------
  final Map<String, List<Map<String, dynamic>>> _vitals = {};

  Future<void> addVital(String email, Map<String, dynamic> vital) async {
    _vitals.putIfAbsent(email, () => []);
    _vitals[email]!.insert(0, vital);
  }

  List<Map<String, dynamic>> getVitals(String email) =>
      _vitals[email] ?? [];
}
