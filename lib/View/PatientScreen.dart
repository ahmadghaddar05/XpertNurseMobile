import 'package:flutter/material.dart';
import 'patientdetailsScreen.dart';
import 'VitalEntryScreen.dart';
import 'MedicationSchedule.dart';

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
              onPressed: () =>
                  Navigator.pushNamed(context, VitalEntryScreen.routeName),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.medical_services),
              label: const Text("Medication Schedule"),
              onPressed: () => Navigator.pushNamed(
                context,
                MedicationScheduleScreen.routeName,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
