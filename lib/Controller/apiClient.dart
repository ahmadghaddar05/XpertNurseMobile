import 'dart:async';

/// ------------------
/// MODEL CLASSES
/// ------------------

class Patient {
  final String id;
  final String name;
  final String email;
  final String gender;
  final DateTime dob;

  Patient({
    required this.id,
    required this.name,
    required this.email,
    required this.gender,
    required this.dob,
  });
}

class Vital {
  final String id;
  final String patientId;
  final String bloodPressure;
  final int heartRate;
  final double temperature;
  final DateTime takenAt;

  Vital({
    required this.id,
    required this.patientId,
    required this.bloodPressure,
    required this.heartRate,
    required this.temperature,
    required this.takenAt,
  });
}

class Medication {
  final String id;
  final String patientId;
  final String name;
  final String dosage;
  final String frequency;

  Medication({
    required this.id,
    required this.patientId,
    required this.name,
    required this.dosage,
    required this.frequency,
  });
}

/// ------------------
/// API CLIENT
/// ------------------

class ApiClient {
  ApiClient._();
  static final ApiClient instance = ApiClient._();

  String? _token;

  // 🔹 LOGIN
  Future<String> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    _token = "mock_token_${email}";
    return _token!;
  }

  // 🔹 REGISTER
  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? gender,
    DateTime? dob,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    print("Registered: $name, $email, $gender, $dob, $phone");
  }

  void logout() {
    _token = null;
  }

  // 🔹 PATIENTS
  Future<List<Patient>> listPatients() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      Patient(
        id: "1",
        name: "John Doe",
        email: "john@example.com",
        gender: "Male",
        dob: DateTime(1990, 5, 12),
      ),
      Patient(
        id: "2",
        name: "Jane Smith",
        email: "jane@example.com",
        gender: "Female",
        dob: DateTime(1995, 7, 23),
      ),
    ];
  }

  Future<Patient> getPatient(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Patient(
      id: id,
      name: "Patient $id",
      email: "patient$id@example.com",
      gender: "Unknown",
      dob: DateTime(2000, 1, 1),
    );
  }

  // 🔹 VITALS
  Future<List<Vital>> listVitals(String patientId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      Vital(
        id: "v1",
        patientId: patientId,
        bloodPressure: "120/80",
        heartRate: 75,
        temperature: 36.6,
        takenAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Vital(
        id: "v2",
        patientId: patientId,
        bloodPressure: "118/76",
        heartRate: 72,
        temperature: 36.7,
        takenAt: DateTime.now(),
      ),
    ];
  }

  // 🔹 MEDICATIONS
  Future<List<Medication>> listMedications(String patientId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      Medication(
        id: "m1",
        patientId: patientId,
        name: "Aspirin",
        dosage: "100mg",
        frequency: "Once daily",
      ),
      Medication(
        id: "m2",
        patientId: patientId,
        name: "Paracetamol",
        dosage: "500mg",
        frequency: "Every 8 hours",
      ),
    ];
  }
}
