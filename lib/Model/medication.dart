// lib/Model/medication.dart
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

  factory Medication.fromJson(Map<String, dynamic> json) {
    return Medication(
      id: json['id'].toString(),
      patientId: json['patientId'],
      name: json['name'],
      dosage: json['dosage'],
      frequency: json['frequency'],
    );
  }
}
