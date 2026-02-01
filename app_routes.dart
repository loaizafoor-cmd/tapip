import 'package:flutter/material.dart';

// Core / Auth
import '../screens/splash_gate.dart';
import '../screens/user_type_selection.dart';
import '../login.dart';
import '../singup.dart';

// Patient
import '../homepage.dart';
import '../screens/doctor_list.dart';
import '../screens/booking_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/payment_success.dart';
import '../screens/profile_screen.dart';
import '../screens/patient_bookings.dart';

// Doctor
import '../screens/doctor_home.dart';
import '../screens/doctor_profile.dart';
import '../screens/doctor_bookings_screen.dart';
import '../screens/doctor_settings.dart';
import '../screens/doctor_time_screen.dart';
import '../screens/doctorpayments.dart';

class AppRoutes {
  // ===== Auth =====
  static const String splash = '/';
  static const String userType = '/userType';
  static const String login = '/login';
  static const String signup = '/signup';

  // ===== Patient =====
  static const String patientHome = '/patientHome';
  static const String doctors = '/doctors';
  static const String booking = '/booking';
  static const String payment = '/payment';
  static const String paymentSuccess = '/paymentSuccess';
  static const String profile = '/profile';
  static const String patientBookings = '/patientBookings';

  // ===== Doctor =====
  static const String doctorHome = '/doctorHome';
  static const String doctorProfile = '/doctorProfile';
  static const String doctorBookings = '/doctorBookings';
  static const String doctorSettings = '/doctorSettings';
  static const String doctorTimes = '/doctorTimes';
  static const String doctorPayments = '/doctorPayments';

  static final Map<String, WidgetBuilder> routes = {
    // Auth
    splash: (_) => const SplashGateScreen(),
    userType: (_) => const UserTypeSelectionScreen(),
    login: (_) => const LoginScreen(),
    signup: (_) => const SignupScreen(),


// Patient
patientHome: (_) => const HomePage(),
doctors: (_) => const DoctorListScreen(),
booking: (_) => const BookingScreen(),

payment: (_) => PaymentScreen(),
paymentSuccess: (_) => const PaymentSuccessScreen(),

profile: (_) => const ProfileScreen(),
patientBookings: (_) => PatientBookings(),


    // Doctor
    doctorHome: (_) => const DoctorHomeScreen(),
    doctorProfile: (_) => const DoctorProfileScreen(),
    doctorBookings: (_) => const DoctorBookingsScreen(),
    doctorSettings: (_) => const DoctorSettingsScreen(),
    doctorTimes: (_) => const DoctorTimeScreen(),
    doctorPayments: (_) => const DoctorPaymentsScreen(),
  };
}
