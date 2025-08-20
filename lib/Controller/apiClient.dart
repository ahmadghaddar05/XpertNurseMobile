// lib/Controller/apiClient.dart
import 'dart:async';
import '../Model/patient.dart';
import '../Model/vital.dart';
import '../Model/medication.dart';

class ApiClient {
  ApiClient._();
  static final ApiClient instance = ApiClient._();

  // ---------------- AUTH ----------------
  Future<String> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (email.isNotEmpty && password.isNotEmpty) {
      return "mock_token_123"; // ✅ Fake token
    } else {
      throw Exception("Invalid credentials");
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (email.isEmpty || password.isEmpty) {
      throw Exception("Email & password required");
    }
    // ✅ pretend success
    return;
  }

  void logout() {
    // ✅ nothing to do offline
  }

  // ---------------- PATIENTS ----------------
  Future<List<Patient>> listPatients() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      Patient(id: "1", name: "John Doe", age: 45, gender: "Male"),
      Patient(id: "2", name: "Jane Smith", age: 32, gender: "Female"),
    ];
  }

  Future<Patient> getPatient(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return Patient(id: id, name: "Patient $id", age: 40, gender: "Other");
  }

  // ---------------- VITALS ----------------
  Future<List<Vital>> listVitals(String patientId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      Vital(
        id: "v1",
        patientId: patientId,
        type: "bp",
        value: "120/80",
        unit: "mmHg",
        takenAt: DateTime.now(),
        notes: "Normal",
      ),
      Vital(
        id: "v2",
        patientId: patientId,
        type: "hr",
        value: "72",
        unit: "bpm",
        takenAt: DateTime.now(),
      ),
    ];
  }

  Future<Vital> createVital(String patientId, Vital v) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return Vital(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      patientId: patientId,
      type: v.type,
      value: v.value,
      unit: v.unit,
      takenAt: DateTime.now(),
      notes: v.notes,
    );
  }

  // ---------------- MEDICATIONS ----------------
  Future<List<Medication>> listMedications(String patientId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      Medication(
        id: "m1",
        patientId: patientId,
        name: "Paracetamol",
        dosage: "500mg",
        frequency: "Twice daily",
      ),
      Medication(
        id: "m2",
        patientId: patientId,
        name: "Amoxicillin",
        dosage: "250mg",
        frequency: "Thrice daily",
      ),
    ];
  }
}
