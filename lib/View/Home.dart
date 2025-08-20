import 'package:flutter/material.dart';
import '../Controller/AuthController.dart';
import 'PatientScreen.dart';
import 'patientdetailsScreen.dart';
import 'MedicationSchedule.dart';
import 'VitalEntryScreen.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = "/home"; // ✅ routeName

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = AuthController.instance.currentUserEmail;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Xpert Nurse"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              AuthController.instance.logout();
              Navigator.pushReplacementNamed(context, "/login"); // ✅ logout works
            },
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Tile(
            icon: Icons.person,
            title: "Profile",
            subtitle: email ?? "View / edit patient info",
            onTap: () => Navigator.pushNamed(
              context,
              PatientScreen.routeName,
            ),
          ),
          _Tile(
            icon: Icons.favorite,
            title: "Vitals",
            subtitle: "Enter patient vitals",
            onTap: () => Navigator.pushNamed(
              context,
              VitalEntryScreen.routeName,
            ),
          ),
          _Tile(
            icon: Icons.calendar_today,
            title: "Medication Schedule",
            subtitle: "View / update medications",
            onTap: () => Navigator.pushNamed(
              context,
              MedicationScheduleScreen.routeName,
            ),
          ),
          _Tile(
            icon: Icons.list,
            title: "Patient Details",
            subtitle: "Detailed info of the patient",
            onTap: () => Navigator.pushNamed(
              context,
              PatientDetailsScreen.routeName,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
