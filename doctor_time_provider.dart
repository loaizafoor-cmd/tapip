import 'package:flutter/material.dart';
import '../data/db_helper.dart';

class DoctorTimeProvider extends ChangeNotifier {
  final DBHelper _db = DBHelper.instance;

  List<Map<String, dynamic>> _times = [];

  List<Map<String, dynamic>> get times => _times;


  Future<void> loadDoctorTimes(int doctorId) async {
    _times = await _db.getDoctorTimes(doctorId);
    notifyListeners();
  }


  Future<void> addTime({
    required int doctorId,
    required String day,
    required String time,
  }) async {
    await _db.addDoctorTime({
      'doctorId': doctorId,
      'day': day,
      'time': time,
      'isBooked': 0,
    });

    await loadDoctorTimes(doctorId);
  }


  Future<void> deleteTime({
    required int timeId,
    required int doctorId,
  }) async {
    await _db.deleteDoctorTime(timeId);
    await loadDoctorTimes(doctorId);
  }


  Future<void> bookTime({
    required int timeId,
    required int doctorId,
  }) async {
    await _db.updateDoctorTimeBooked(timeId, true);
    await loadDoctorTimes(doctorId);
  }

  Future<void> unBookTime({
    required int timeId,
    required int doctorId,
  }) async {
    await _db.updateDoctorTimeBooked(timeId, false);
    await loadDoctorTimes(doctorId);
  }


  Future<List<Map<String, dynamic>>> getAvailableTimes(
      int doctorId) async {
    final all = await _db.getDoctorTimes(doctorId);

    return all.where((t) => t['isBooked'] == 0).toList();
  }
}
