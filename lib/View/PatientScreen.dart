import 'package:flutter/material.dart';
import 'PatientDetailsScreen.dart';

class PatientScreen extends StatelessWidget {
  static const routeName = "/patient-screen";

  const PatientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Patient")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.person),
              label: const Text("View Profile"),
              onPressed: () => Navigator.pushNamed(
                context,
                PatientDetailsScreen.routeName,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Add Vital"),
              onPressed: () {
                // TODO: implement Add Vital navigation
              },
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.medical_services),
              label: const Text("Medication Schedule"),
              onPressed: () {
                // TODO: implement Medication Schedule navigation
              },
            ),
          ],
        ),
      ),
    );
  }
}
