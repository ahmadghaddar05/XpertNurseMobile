import 'package:flutter/material.dart';
import 'package:xpertnurse/Controller/authController.dart';
import 'package:xpertnurse/Model/vital.dart';
import 'package:xpertnurse/Controller/authStore.dart';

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

    final v = Vital(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      patientId: email,
      bloodPressure: _bp.text.trim(),
      heartRate: int.tryParse(_hr.text.trim()) ?? 0,
      temperature: double.tryParse(_temp.text.trim()) ?? 0.0,
      takenAt: DateTime.now(),
    );

    await LocalAuthStore.instance.addVital(email, v);

    if (!mounted) return;
    setState(() => _saving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Vital saved successfully")),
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
