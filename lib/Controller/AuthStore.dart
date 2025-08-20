import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../Model/medication.dart';
import '../Model/vital.dart';

class LocalAuthStore with ChangeNotifier {
  LocalAuthStore._();
  static final LocalAuthStore instance = LocalAuthStore._();

  final Map<String, List<Vital>> _userVitals = {};
  final Map<String, List<MedicationReminder>> _userReminders = {};

  // ------------------ VITALS -------------------
  Future<void> addVital(String email, Vital v) async {
    _userVitals.putIfAbsent(email, () => []);
    _userVitals[email]!.add(v);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final data = _userVitals[email]!.map((e) => e.toJson()).toList();
    await prefs.setString("vitals_$email", jsonEncode(data));
  }

  Future<List<Vital>> getVitals(String email) async {
    if (_userVitals.containsKey(email)) return _userVitals[email]!;

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString("vitals_$email");
    if (raw != null) {
      final list =
      (jsonDecode(raw) as List).map((e) => Vital.fromJson(e)).toList();
      _userVitals[email] = list;
      return list;
    }
    return [];
  }

  // ------------------ REMINDERS -------------------
  Future<List<MedicationReminder>> listReminders(String email) async {
    if (_userReminders.containsKey(email)) return _userReminders[email]!;

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString("reminders_$email");
    if (raw != null) {
      final list = MedicationReminder.decodeList(raw);
      _userReminders[email] = list;
      return list;
    }
    return [];
  }

  Future<void> upsertReminder(String email, MedicationReminder reminder) async {
    final list = await listReminders(email);
    final idx = list.indexWhere((r) => r.id == reminder.id);

    if (idx >= 0) {
      list[idx] = reminder;
    } else {
      list.add(reminder);
    }

    _userReminders[email] = list;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("reminders_$email", MedicationReminder.encodeList(list));
  }

  Future<void> deleteReminder(String email, String id) async {
    final list = await listReminders(email);
    list.removeWhere((r) => r.id == id);
    _userReminders[email] = list;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("reminders_$email", MedicationReminder.encodeList(list));
  }
}
