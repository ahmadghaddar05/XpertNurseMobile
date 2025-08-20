import 'package:flutter/foundation.dart';
import '../Model/patient.dart';
import '../Model/vital.dart';
import '../Model/medication.dart';
import 'apiClient.dart';

class PatientController with ChangeNotifier {
  PatientController._();
  static final PatientController instance = PatientController._();

  bool _loading = false;
  String? _error;
  List<Patient> _patients = [];
  Patient? _current;
  List<Vital> _vitals = [];
  List<Medication> _meds = [];

  bool get isLoading => _loading;
  String? get error => _error;
  List<Patient> get patients => _patients;
  Patient? get current => _current;
  List<Vital> get vitals => _vitals;
  List<Medication> get medications => _meds;

  Future<void> loadPatients() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _patients = await ApiClient.instance.listPatients();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> openPatient(String id) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _current = await ApiClient.instance.getPatient(id);
      _vitals = await ApiClient.instance.listVitals(id);
      _meds = await ApiClient.instance.listMedications(id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> addVital(Vital v) async {
    if (_current == null) return;
    final saved = await ApiClient.instance.createVital(_current!.id, v);
    _vitals = [saved, ..._vitals];
    notifyListeners();
  }
}
