import 'package:flutter/material.dart';
import '../data/db_helper.dart';

class DoctorProvider extends ChangeNotifier {
  final DBHelper _db = DBHelper.instance;

  List<Map<String, dynamic>> doctors = [];

  Future<void> loadDoctors() async {
    doctors = await _db.getDoctors();
    notifyListeners();
  }

  Future<void> refreshDoctors() async {
    await loadDoctors();
  }
}
