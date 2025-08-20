import 'dart:convert';

class MedicationReminder {
  final String id;
  final String title;
  final DateTime date;
  final DateTime time;
  final bool enabled;

  MedicationReminder({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    this.enabled = true,
  });

  MedicationReminder copyWith({
    String? id,
    String? title,
    DateTime? date,
    DateTime? time,
    bool? enabled,
  }) {
    return MedicationReminder(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      time: time ?? this.time,
      enabled: enabled ?? this.enabled,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "date": date.toIso8601String(),
    "time": time.toIso8601String(),
    "enabled": enabled,
  };

  factory MedicationReminder.fromJson(Map<String, dynamic> json) {
    return MedicationReminder(
      id: json["id"],
      title: json["title"],
      date: DateTime.parse(json["date"]),
      time: DateTime.parse(json["time"]),
      enabled: json["enabled"] ?? true,
    );
  }

  /// Encode list of reminders into a JSON string
  static String encodeList(List<MedicationReminder> reminders) =>
      jsonEncode(reminders.map((e) => e.toJson()).toList());

  /// Decode list of reminders from JSON string
  static List<MedicationReminder> decodeList(String raw) {
    final List data = jsonDecode(raw);
    return data.map((e) => MedicationReminder.fromJson(e)).toList();
  }
}
