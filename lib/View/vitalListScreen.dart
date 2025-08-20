import 'package:flutter/material.dart';
import '../Controller/AuthController.dart';
import '../Controller/AuthStore.dart';
import '../Model/vital.dart';

class VitalListScreen extends StatefulWidget {
  static const routeName = "/vitals-list";
  const VitalListScreen({super.key});

  @override
  State<VitalListScreen> createState() => _VitalListScreenState();
}

class _VitalListScreenState extends State<VitalListScreen> {
  List<Vital> _vitals = [];

  @override
  void initState() {
    super.initState();
    _loadVitals();
  }

  Future<void> _loadVitals() async {
    final email = AuthController.instance.currentUserEmail;
    if (email == null) return;
    final vitals = await LocalAuthStore.instance.getVitals(email);
    setState(() => _vitals = vitals);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vitals History")),
      body: _vitals.isEmpty
          ? const Center(child: Text("No vitals yet."))
          : ListView.builder(
        itemCount: _vitals.length,
        itemBuilder: (context, i) {
          final v = _vitals[i];
          return Card(
            child: ListTile(
              title: Text("BP: ${v.bloodPressure}, HR: ${v.heartRate}"),
              subtitle: Text("Temp: ${v.temperature} °C"),
              trailing: Text(
                "${v.takenAt.day}/${v.takenAt.month} "
                    "${v.takenAt.hour}:${v.takenAt.minute.toString().padLeft(2, '0')}",
              ),
            ),
          );
        },
      ),
    );
  }
}
