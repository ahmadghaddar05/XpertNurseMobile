import 'package:flutter/material.dart';

// Replace with your actual User model
class User {
  final String? fullName;
  final String? phone;
  final String? mrn;
  final String? dob;

  User({this.fullName, this.phone, this.mrn, this.dob});
}

class PatientDetailsScreen extends StatelessWidget {
  static const routeName = "/patient-details";

  final User? user;

  const PatientDetailsScreen({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Patient Details")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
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

  Widget _infoTile(String label, String value) {
    return ListTile(
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }
}
