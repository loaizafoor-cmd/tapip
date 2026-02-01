import 'package:flutter/material.dart';
import '../data/db_helper.dart';

class BookingProvider extends ChangeNotifier {
  final DBHelper _db = DBHelper.instance;

  List<Map<String, dynamic>> patientBookings = [];

  Future<void> createBooking({
    required int patientUserId,
    required int doctorId,
    required String doctorName,
    required String specialty,
    required String day,
    required String time,
    required double price,
  }) async {
    await _db.addBooking({
      'patientUserId': patientUserId,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'specialty': specialty,
      'day': day,
      'time': time,
      'price': price,
      'status': 'pending',
    });

    notifyListeners();
  }

  Future<void> loadPatientBookings() async {
    patientBookings = await _db.getBookings();
    notifyListeners();
  }

  getDoctorBookings(int i) {}

  updateBookingStatus(int bookingId, String s) {}
}