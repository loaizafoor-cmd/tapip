import 'package:flutter/material.dart';
import 'core/app_routes.dart';
import 'screens/widgets/patient_bottom_nav.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Doctor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Welcome =====
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Welcome!\nWhere would you like to book today?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Recommended Doctors',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView(
                children: [
                  _doctorCard(
                    context,
                    doctorId: 1,
                    name: 'Dr. Ahmed Ali',
                    specialty: 'Internal Medicine',
                    rating: 4.6,
                    price: 200,
                  ),
                  _doctorCard(
                    context,
                    doctorId: 2,
                    name: 'Dr. Sara Khaled',
                    specialty: 'Pediatrics',
                    rating: 4.8,
                    price: 150,
                  ),
                  _doctorCard(
                    context,
                    doctorId: 3,
                    name: 'Dr. Khaled Yassin',
                    specialty: 'Ophthalmology',
                    rating: 4.5,
                    price: 250,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const PatientBottomNav(currentIndex: 0),
    );
  }

  static Widget _doctorCard(
    BuildContext context, {
    required int doctorId,
    required String name,
    required String specialty,
    required double rating,
    required double price,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          radius: 24,
          child: Icon(Icons.person),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(specialty),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 18),
            Text(rating.toString()),
          ],
        ),
        onTap: () {
          Navigator.pushNamed(
            context,
            AppRoutes.booking,
            arguments: {
              'doctorId': doctorId,      
              'doctorName': name,
              'specialty': specialty,
              'price': price,
            },
          );
        },
      ),
    );
  }
}
