import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_routes.dart';
import '../providers/doctor_provider.dart';
import 'widgets/patient_bottom_nav.dart';

class DoctorListScreen extends StatefulWidget {
  const DoctorListScreen({super.key});

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {
  @override
  void initState() {
    super.initState();
    
    context.read<DoctorProvider>().loadDoctors();
  }

  @override
  Widget build(BuildContext context) {
    final doctors = context.watch<DoctorProvider>().doctors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctors'),
      ),
      body: doctors.isEmpty
          ? const Center(child: Text('No doctors available'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                final d = doctors[index];

                return _doctorCard(
                  context,
                  doctorId: d['id'],
                  name: d['name'],
                  specialty: d['specialty'],
                  price: (d['price'] as num).toDouble(),
                );
              },
            ),

      bottomNavigationBar: const PatientBottomNav(currentIndex: 1),
    );
  }

  Widget _doctorCard(
    BuildContext context, {
    required int doctorId,
    required String name,
    required String specialty,
    required double price,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(specialty),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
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
