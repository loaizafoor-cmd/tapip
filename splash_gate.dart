import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../core/app_routes.dart';

class SplashGateScreen extends StatelessWidget {
  const SplashGateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    Future.microtask(() {
      if (!context.mounted) return;

      if (auth.isLoggedIn) {
        if (auth.userType == 'doctor') {
          Navigator.pushReplacementNamed(context, AppRoutes.doctorHome);
        } else {
          Navigator.pushReplacementNamed(context, AppRoutes.patientHome);
        }
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.userType);
      }
    });

    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
