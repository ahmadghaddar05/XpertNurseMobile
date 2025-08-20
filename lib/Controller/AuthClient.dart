import '../Model/User.dart';
import '../Model/vital.dart';
import '../Model/medication.dart';
import '../View/MedicationReminder.dart';
import 'AuthStore.dart';

class ApiClient {
  ApiClient._internal();
  static final ApiClient instance = ApiClient._internal();

  /// Register
  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    final user = AppUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email.toLowerCase(),
      phone: phone,
      gender: "unknown",
      passwordHash: password, // 🔑 you can hash in store if needed
    );

    await LocalAuthStore.instance.saveUser(user);
  }

  /// Login
  Future<String> login({
    required String email,
    required String password,
  }) async {
    final user = await LocalAuthStore.instance.getUserByEmail(email.toLowerCase());
    if (user == null) throw Exception("User not found");
    if (user.passwordHash != password) {
      throw Exception("Invalid password");
    }
    return "fake_jwt_token_${user.id}"; // return token
  }

  /// Logout
  void logout() {
    // If you need to clear sessions later, handle here
  }

  /// Add vital
  Future<void> addVital(String email, Vital vital) async {
    await LocalAuthStore.instance.addVital(email.toLowerCase(), vital);
  }

  /// Get vitals
  Future<List<Vital>> getVitals(String email) async {
    return await LocalAuthStore.instance.getVitals(email.toLowerCase());
  }

  /// Medication reminders
  Future<void> upsertReminder(String email, MedicationReminder reminder) async {
    await LocalAuthStore.instance.upsertReminder(email.toLowerCase(), reminder);
  }

  Future<void> deleteReminder(String email, String reminderId) async {
    await LocalAuthStore.instance.deleteReminder(email.toLowerCase(), reminderId);
  }

  Future<List<MedicationReminder>> getReminders(String email) async {
    return await LocalAuthStore.instance.getReminders(email.toLowerCase());
  }
}
