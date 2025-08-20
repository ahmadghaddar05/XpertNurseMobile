import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../Model/vital.dart';

class VitalController {
  static final VitalController instance = VitalController._internal();
  VitalController._internal();

  Future<void> addVital(String email, Vital v) async {
    final prefs = await SharedPreferences.getInstance();
    final key = "vitals_$email";

    // get current list
    final currentJson = prefs.getString(key);
    List<Vital> current = [];
    if (currentJson != null) {
      final List<dynamic> decoded = jsonDecode(currentJson);
      current = decoded.map((e) => Vital.fromJson(e)).toList();
    }

    // add new one
    current.add(v);

    // save back
    await prefs.setString(
      key,
      jsonEncode(current.map((v) => v.toJson()).toList()),
    );
  }

  Future<List<Vital>> getVitals(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final key = "vitals_$email";

    final currentJson = prefs.getString(key);
    if (currentJson == null) return [];

    final List<dynamic> decoded = jsonDecode(currentJson);
    return decoded.map((e) => Vital.fromJson(e)).toList();
  }

  Future<void> clearVitals(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final key = "vitals_$email";
    await prefs.remove(key);
  }
}
