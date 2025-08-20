class MedicationReminder {
  final String id;
  final String medicine;
  final String dosage;
  final String time;
  final bool enabled;

  MedicationReminder({
    required this.id,
    required this.medicine,
    required this.dosage,
    required this.time,
    this.enabled = true,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'medicine': medicine,
    'dosage': dosage,
    'time': time,
    'enabled': enabled,
  };

  factory MedicationReminder.fromJson(Map<String, dynamic> json) =>
      MedicationReminder(
        id: json['id'],
        medicine: json['medicine'],
        dosage: json['dosage'],
        time: json['time'],
        enabled: json['enabled'] ?? true,
      );

  MedicationReminder copyWith({bool? enabled}) {
    return MedicationReminder(
      id: id,
      medicine: medicine,
      dosage: dosage,
      time: time,
      enabled: enabled ?? this.enabled,
    );
  }
}
