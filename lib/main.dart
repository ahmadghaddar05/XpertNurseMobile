import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Controller/AuthController.dart';
import 'View/Home.dart';
import 'View/Login.dart';
import 'View/Register.dart';
import 'View/PatientScreen.dart';
import 'View/patientdetailsScreen.dart';
import 'View/VitalEntryScreen.dart';
import 'View/MedicationSchedule.dart';

void main() {
  runApp(const XpertNurseApp());
}

class XpertNurseApp extends StatelessWidget {
  const XpertNurseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: AuthController.instance,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Xpert Nurse',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          useMaterial3: true,
        ),
        home: const SplashScreen(), // ✅ initial screen
        routes: {
          LoginScreen.routeName: (_) => const LoginScreen(),
          RegisterScreen.routeName: (_) => const RegisterScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
          PatientScreen.routeName: (_) => const PatientScreen(),
          PatientDetailsScreen.routeName: (_) => const PatientDetailsScreen(),
          VitalEntryScreen.routeName: (_) => const VitalEntryScreen(),
          MedicationScheduleScreen.routeName: (_) =>
          const MedicationScheduleScreen(),
        },
      ),
    );
  }
}

/// ✅ Splash screen to decide where to go
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await Future.delayed(const Duration(seconds: 1)); // small delay

    final auth = AuthController.instance;
    if (auth.token != null && auth.currentUserEmail != null) {
      // Already logged in
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    } else {
      Navigator.pushReplacementNamed(context, LoginScreen.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(color: Colors.teal),
      ),
    );
  }
}
