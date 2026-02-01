import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class DoctorDetailsScreen extends StatelessWidget {
  const DoctorDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;

    final doctor = args ??
        {'name': 'Dr. Ahmed Mohammed', 'specialty': 'Internal Medicine', 'price': 200};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 44,
              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.12),
              child: const Icon(Icons.person, size: 44),
            ),
            const SizedBox(height: 12),
            Text(
              doctor['name'],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              doctor['specialty'],
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Text(
              '${doctor['price']} SAR',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.booking,
                    arguments: doctor,    
                  );
                },
                icon: const Icon(Icons.calendar_today),
                label: const Text('Book Appointment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
