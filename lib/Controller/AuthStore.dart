import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../Model/User.dart';
import '../Model/vital.dart';
import '../View/MedicationReminder.dart';

class LocalAuthStore {
  LocalAuthStore._();
  static final LocalAuthStore instance = LocalAuthStore._();

  // ==================== KEYS ====================
  static const _indexKey = '_user_index';
  static const _userPrefix = '_user_';
  static const _reminderPrefix = '_reminders_';
  static const _vitalsPrefix = '_vitals_';

  // ==================== USER METHODS ====================

  /// Save a new user
  Future<void> saveUser(AppUser user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '$_userPrefix${user.email.toLowerCase()}',
      jsonEncode(user.toMap()),
    );

    final list = prefs.getStringList(_indexKey) ?? <String>[];
    if (!list.contains(user.email.toLowerCase())) {
      list.add(user.email.toLowerCase());
      await prefs.setStringList(_indexKey, list);
    }
  }

  /// Update existing user
  Future<void> updateUser(AppUser user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '$_userPrefix${user.email.toLowerCase()}',
      jsonEncode(user.toMap()),
    );
  }

  /// Get a user by email
  Future<AppUser?> getUserByEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('$_userPrefix${email.toLowerCase()}');
    if (jsonString == null) return null;
    return AppUser.fromJson(jsonDecode(jsonString));
  }

  /// Check if a user exists
  Future<bool> emailExists(String email) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey('$_userPrefix${email.toLowerCase()}');
  }

  // ==================== MEDICATION REMINDERS ====================

  Future<List<MedicationReminder>> getReminders(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_reminderPrefix${email.toLowerCase()}';
    final jsonString = prefs.getString(key);
    if (jsonString == null) return [];

    final List<dynamic> data = jsonDecode(jsonString);
    return data.map((e) => MedicationReminder.fromJson(e)).toList();
  }

  Future<void> upsertReminder(String email, MedicationReminder reminder) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_reminderPrefix${email.toLowerCase()}';

    final current = await getReminders(email);
    final index = current.indexWhere((r) => r.id == reminder.id);

    if (index >= 0) {
      current[index] = reminder;
    } else {
      current.add(reminder);
    }

    await prefs.setString(
      key,
      jsonEncode(current.map((r) => r.toJson()).toList()),
    );
  }

  Future<void> deleteReminder(String email, String reminderId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_reminderPrefix${email.toLowerCase()}';

    final current = await getReminders(email);
    current.removeWhere((r) => r.id == reminderId);

    await prefs.setString(
      key,
      jsonEncode(current.map((r) => r.toJson()).toList()),
    );
  }

  // ==================== VITALS ====================

  Future<void> addVital(String email, Vital vital) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_vitalsPrefix${email.toLowerCase()}';

    final current = await getVitals(email);
    current.add(vital);

    await prefs.setString(
      key,
      jsonEncode(current.map((v) => v.toJson()).toList()),
    );
  }

  Future<List<Vital>> getVitals(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_vitalsPrefix${email.toLowerCase()}';

    final jsonString = prefs.getString(key);
    if (jsonString == null) return [];

    final List<dynamic> data = jsonDecode(jsonString);
    return data.map((e) => Vital.fromJson(e)).toList();
  }
}
