import 'package:flutter/material.dart';
import 'package:xpertnurse/Controller/AuthController.dart';
import 'package:xpertnurse/Controller/AuthStore.dart';
import 'package:xpertnurse/Model/vital.dart';

class VitalEntryScreen extends StatefulWidget {
  static const routeName = "/vital-entry";

  const VitalEntryScreen({super.key});

  @override
  State<VitalEntryScreen> createState() => _VitalEntryScreenState();
}

class _VitalEntryScreenState extends State<VitalEntryScreen> {
  final TextEditingController _bp = TextEditingController();
  final TextEditingController _hr = TextEditingController();
  final TextEditingController _temp = TextEditingController();

  bool _saving = false;

  @override
  void dispose() {
    _bp.dispose();
    _hr.dispose();
    _temp.dispose();
    super.dispose();
  }

  Future<void> _saveVital() async {
    if (_bp.text.isEmpty || _hr.text.isEmpty || _temp.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter all fields")),
      );
      return;
    }

    setState(() => _saving = true);

    final email = AuthController.instance.currentUserEmail;
    if (email == null) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No logged in user found")),
      );
      return;
    }

    // Create 3 vitals
    final bpVital = Vital(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      patientId: email,
      type: "bp",
      value: _bp.text.trim(),
      unit: "mmHg",
      takenAt: DateTime.now(),
      notes: "Blood Pressure",
    );

    final hrVital = Vital(
      id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
      patientId: email,
      type: "hr",
      value: _hr.text.trim(),
      unit: "bpm",
      takenAt: DateTime.now(),
      notes: "Heart Rate",
    );

    final tempVital = Vital(
      id: (DateTime.now().millisecondsSinceEpoch + 2).toString(),
      patientId: email,
      type: "temp",
      value: _temp.text.trim(),
      unit: "°C",
      takenAt: DateTime.now(),
      notes: "Temperature",
    );

    // Save them locally
    await LocalAuthStore.instance.addVital(email, bpVital);
    await LocalAuthStore.instance.addVital(email, hrVital);
    await LocalAuthStore.instance.addVital(email, tempVital);

    if (!mounted) return;
    setState(() => _saving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Vitals saved successfully")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Vital Entry")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _bp,
              decoration: const InputDecoration(
                labelText: "Blood Pressure (e.g. 120/80)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _hr,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Heart Rate (bpm)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _temp,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Temperature (°C)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            _saving
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: _saveVital,
              child: const Text("Save Vital"),
            ),
          ],
        ),
      ),
    );
  }
}
