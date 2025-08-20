import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../Controller/AuthClient.dart';
import '../Controller/AuthController.dart';
import '../Model/MedicationReminder.dart';
import '../Model/medication.dart';
import '../Store/LocalAuthStore.dart';

class MedicationScheduleScreen extends StatefulWidget {
  static const routeName = "/medication-schedule";

  const MedicationScheduleScreen({super.key});

  @override
  State<MedicationScheduleScreen> createState() =>
      _MedicationScheduleScreenState();
}

class _MedicationScheduleScreenState extends State<MedicationScheduleScreen> {
  List<MedicationReminder> _reminders = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final email = AuthController.instance.currentUserEmail;
    if (email != null) {
      _reminders = await LocalAuthStore.instance.listReminders(email);
    }
    setState(() => _loading = false);
  }

  Future<void> _addReminder() async {
    final titleController = TextEditingController();
    DateTime? selectedDate;
    TimeOfDay? selectedTime;

    await showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(builder: (ctx, setDialogState) {
          return AlertDialog(
            title: const Text("New Reminder"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final d = await showDatePicker(
                      context: ctx,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (d != null) setDialogState(() => selectedDate = d);
                  },
                  child: Text(selectedDate == null
                      ? "Pick Date"
                      : selectedDate.toString().split(" ").first),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final t = await showTimePicker(
                      context: ctx,
                      initialTime: TimeOfDay.now(),
                    );
                    if (t != null) setDialogState(() => selectedTime = t);
                  },
                  child: Text(selectedTime == null
                      ? "Pick Time"
                      : selectedTime!.format(ctx)),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (titleController.text.isNotEmpty &&
                      selectedDate != null &&
                      selectedTime != null) {
                    final dt = DateTime(
                      selectedDate!.year,
                      selectedDate!.month,
                      selectedDate!.day,
                      selectedTime!.hour,
                      selectedTime!.minute,
                    );
                    final reminder = MedicationReminder(
                      id: const Uuid().v4(),
                      title: titleController.text,
                      date: selectedDate!,
                      time: dt,
                    );
                    _save(reminder);
                    Navigator.pop(ctx);
                  }
                },
                child: const Text("Save"),
              )
            ],
          );
        });
      },
    );
  }

  Future<void> _save(MedicationReminder r) async {
    final email = AuthController.instance.currentUserEmail;
    if (email == null) return;
    await LocalAuthStore.instance.upsertReminder(email, r);
    _load();
  }

  Future<void> _toggle(MedicationReminder r, bool enabled) async {
    final email = AuthController.instance.currentUserEmail;
    if (email == null) return;
    final updated = r.copyWith(enabled: enabled);
    await LocalAuthStore.instance.upsertReminder(email, updated);
    _load();
  }

  Future<void> _delete(MedicationReminder r) async {
    final email = AuthController.instance.currentUserEmail;
    if (email == null) return;
    await LocalAuthStore.instance.deleteReminder(email, r.id);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Medication Schedule")),
      floatingActionButton: FloatingActionButton(
        onPressed: _addReminder,
        child: const Icon(Icons.add),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _reminders.isEmpty
          ? const Center(child: Text("No reminders yet"))
          : ListView.builder(
        itemCount: _reminders.length,
        itemBuilder: (ctx, i) {
          final r = _reminders[i];
          return Card(
            child: ListTile(
              title: Text(r.title),
              subtitle: Text(
                "${r.date.toString().split(" ").first} @ ${TimeOfDay.fromDateTime(r.time).format(context)}",
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Switch(
                    value: r.enabled,
                    onChanged: (val) => _toggle(r, val),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _delete(r),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
