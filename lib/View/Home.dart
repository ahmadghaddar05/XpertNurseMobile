import 'package:flutter/material.dart';
import 'MedicationSchedule.dart';
import 'VitalEntryScreen.dart';
import 'VitalListScreen.dart';
import 'PatientScreen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = "/home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final List<Widget> _screens = const [
    PatientScreen(),
    VitalEntryScreen(),
    VitalListScreen(),
    MedicationScheduleScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add Vital"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Vitals List"),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "Reminders"),
        ],
      ),
    );
  }
}
