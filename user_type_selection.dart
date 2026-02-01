import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_routes.dart';
import '../providers/auth_provider.dart';

class UserTypeSelectionScreen extends StatelessWidget {
  const UserTypeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final selected = auth.userType;

    final primary = Theme.of(context).colorScheme.primary;
    final muted = Colors.grey.shade600;
    final line = Colors.grey.shade300;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose the account type'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),

            const Text(
              'Log in as',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            Text(
              'Please select your account type to continue in the My Doctor app',
              style: TextStyle(
                color: muted,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 28),

            _RoleCard(
              title: 'Patient',
              description:
                  'Book your appointment and browse the best doctors',
              icon: Icons.person_outline,
              selected: selected == 'patient',
              primary: primary,
              muted: muted,
              line: line,
              onTap: () => auth.setUserType('patient'),
            ),

            const SizedBox(height: 14),

            _RoleCard(
              title: 'Doctor',
              description:
                  'Accept bookings and manage your clinic with ease',
              icon: Icons.medical_services_outlined,
              selected: selected == 'doctor',
              primary: primary,
              muted: muted,
              line: line,
              onTap: () => auth.setUserType('doctor'),
            ),

            const Spacer(),

            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: selected == null
                    ? null
                    : () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.login,
                        );
                      },
                child: const Text(
                  'Continue',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _RoleCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  final Color primary;
  final Color muted;
  final Color line;

  const _RoleCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.selected,
    required this.onTap,
    required this.primary,
    required this.muted,
    required this.line,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? primary : line,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                size: 28,
                color: primary,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),

            if (selected)
              Icon(
                Icons.check_circle,
                color: primary,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }
}
