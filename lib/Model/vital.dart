import 'dart:convert';

class Vital {
  final String id;
  final String patientId;
  final String type;   // bp, hr, temp
  final String value;  // e.g. "120/80" or "72"
  final String unit;   // mmHg, bpm, °C
  final DateTime takenAt;
  final String? notes;

  Vital({
    required this.id,
    required this.patientId,
    required this.type,
    required this.value,
    required this.unit,
    required this.takenAt,
    this.notes,
  });

  factory Vital.fromJson(Map<String, dynamic> json) {
    return Vital(
      id: json['id'],
      patientId: json['patientId'],
      type: json['type'],
      value: json['value'],
      unit: json['unit'],
      takenAt: DateTime.parse(json['takenAt']),
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'type': type,
      'value': value,
      'unit': unit,
      'takenAt': takenAt.toIso8601String(),
      'notes': notes,
    };
  }
}
