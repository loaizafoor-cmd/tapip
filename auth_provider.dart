import 'package:flutter/material.dart';
import '../data/db_helper.dart';

class AuthProvider extends ChangeNotifier {
  final DBHelper _db = DBHelper.instance;

  bool isLoading = false;
  bool isLoggedIn = false;

  int? userId;        
  int? doctorId;      
  String? userType;   
  String? fullName;
  String? phone;

  void setUserType(String type) {
    userType = type; 
    notifyListeners();
  }

  Future<void> loadSession() async {
  }

  Future<bool> login(String phoneInput, String passwordInput) async {
    isLoading = true;
    notifyListeners();

    final row = await _db.getUserByPhoneAndPassword(
      phone: phoneInput.trim(),
      password: passwordInput,
    );

    if (row == null) {
      isLoading = false;
      notifyListeners();
      return false;
    }

    userId = row['id'] as int;
    fullName = (row['fullName'] ?? '').toString();
    phone = (row['phone'] ?? '').toString();
    userType = (row['userType'] ?? '').toString();
    doctorId = row['doctorId'] as int?;
    isLoggedIn = true;

    isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> singup({
    required String fullName,
    required String phoneInput,
    required String passwordInput,
  }) async {
    isLoading = true;
    notifyListeners();

    final type = (userType ?? 'patient').trim();

    try {
      final newUserId = await _db.createUser(
        fullName: fullName.trim(),
        phone: phoneInput.trim(),
        password: passwordInput,
        userType: type,
      );

      userId = newUserId;
      this.fullName = fullName.trim();
      phone = phoneInput.trim();
      isLoggedIn = true;

      if (type == 'doctor') {
        final newDoctorId = await _db.addDoctorProfile(
          name: fullName.trim(),
          specialty: 'عام',
          experienceYears: 0,
          rating: 4.5,
          price: 0,
          city: 'غير محدد',
        );

        doctorId = newDoctorId;
        await _db.setUserDoctorId(userId: newUserId, doctorId: newDoctorId);
      } else {
        doctorId = null;
      }

      isLoading = false;
      notifyListeners();
      return true;
    } catch (_) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    isLoggedIn = false;
    userId = null;
    doctorId = null;
    userType = null;
    fullName = null;
    phone = null;
    notifyListeners();
  }
}
