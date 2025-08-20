import 'package:flutter/material.dart';
import 'package:xpertnurse/View/MedicationReminder.dart';
import '../Controller/AuthController.dart';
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
  final _screens = [
    const PatientScreen(),
    const VitalEntryScreen(),
    const VitalListScreen(),
    const MedicationReminder(id: id, title: title, date: date, time: time)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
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
