import 'package:flutter/material.dart';
import '../Controller/AuthController.dart';

class PatientDetailsScreen extends StatelessWidget {
  static const routeName = "/patient-details";

  const PatientDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Patient Details")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Builder(
          builder: (_) {
            final auth = AuthController.instance;
            final name = auth.name ?? '-';
            final email = auth.currentUserEmail ?? '-';
            final phone = auth.phone ?? '-';
            final gender = auth.gender ?? '-';
            final dob = auth.dob?.toIso8601String().split('T').first ?? '-';
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _infoTile("Full Name", name),
                _infoTile("Email", email),
                _infoTile("Phone", phone),
                _infoTile("Gender", gender),
                _infoTile("DOB", dob),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return ListTile(
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }
}
