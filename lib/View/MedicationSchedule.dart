import 'package:flutter/material.dart';
import '../Controller/AuthController.dart';
import '../Controller/AuthStore.dart';
import '../Model/medication.dart';
import 'MedicationReminder.dart'; // Make sure this contains MedicationReminder

class MedicationScheduleScreen extends StatefulWidget {
  static const routeName = "/medication-schedule";

  const MedicationScheduleScreen({super.key});

  @override
  State<MedicationScheduleScreen> createState() => _MedicationScheduleScreenState();
}

class _MedicationScheduleScreenState extends State<MedicationScheduleScreen> {
  List<MedicationReminder> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final email = AuthController.instance.token; // Or use stored email
    if (email == null) return;
    final list = await LocalAuthStore.instance.getReminders(email);
    setState(() => _items = list);
  }

  Future<void> _toggle(MedicationReminder r, bool enabled) async {
    final email = AuthController.instance.token; // Or use stored email
    if (email == null) return;
    final updated = r.copyWith(enabled: enabled);
    await LocalAuthStore.instance.upsertReminder(email, updated);
    await _load();
  }

  Future<void> _delete(MedicationReminder r) async {
    final email = AuthController.instance.token; // Or use stored email
    if (email == null) return;
    await LocalAuthStore.instance.deleteReminder(email, r.id);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Medication Schedule")),
      body: ListView.builder(
        itemCount: _items.length,
        itemBuilder: (context, i) {
          final reminder = _items[i];
          return ListTile(
            title: Text(reminder.time),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Switch(
                  value: reminder.enabled,
                  onChanged: (v) => _toggle(reminder, v),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _delete(reminder),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
