import 'package:flutter/material.dart';
import 'PatientDetailsScreen.dart'; // adjust import path to where your User model is

class PatientProfileScreen extends StatelessWidget {
  static const routeName = "/patient-profile";

  final User? user; // Pass the user data when navigating

  const PatientProfileScreen({super.key, this.user});

  Widget _infoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Text(
            "$title: ",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: user == null
            ? const Center(
          child: Text("No patient data available"),
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoTile("Full Name", user?.fullName ?? "-"),
            _infoTile("Phone", user?.phone ?? "-"),
            _infoTile("MRN", user?.mrn ?? "-"),
            _infoTile("DOB", user?.dob ?? "-"),
          ],
        ),
      ),
    );
  }
}
