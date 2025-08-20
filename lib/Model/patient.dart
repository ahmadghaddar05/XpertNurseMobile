// lib/Model/patient.dart
class Patient {
  final String id;
  final String name;
  final int age;
  final String gender;

  Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'].toString(),
      name: json['name'],
      age: json['age'],
      gender: json['gender'],
    );
  }
}
