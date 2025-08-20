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

  Map<String, dynamic> toJson() => {
    "id": id,
    "patientId": patientId,
    "bloodPressure": bloodPressure,
    "heartRate": heartRate,
    "temperature": temperature,
    "takenAt": takenAt.toIso8601String(),
  };

  factory Vital.fromJson(Map<String, dynamic> json) => Vital(
    id: json["id"],
    patientId: json["patientId"],
    bloodPressure: json["bloodPressure"],
    heartRate: json["heartRate"],
    temperature: (json["temperature"] as num).toDouble(),
    takenAt: DateTime.parse(json["takenAt"]),
  );
}
