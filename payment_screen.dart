import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../providers/auth_provider.dart';
import '../core/app_routes.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final Object? rawArgs = ModalRoute.of(context)?.settings.arguments;
    final Map<String, dynamic> args =
        rawArgs is Map ? Map<String, dynamic>.from(rawArgs) : {};

    final auth = context.read<AuthProvider>();

    final int doctorId = (args['doctorId'] as num?)?.toInt() ?? 0;
    final String doctorName =
        (args['doctorName'] ?? '').toString();
    final String specialty =
        (args['specialty'] ?? '').toString();
    final String day =
        (args['day'] ?? '').toString();
    final String time =
        (args['time'] ?? '').toString();
    final double price =
        (args['price'] as num?)?.toDouble() ?? 0.0;


    if (doctorId == 0 || doctorName.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Payment')),
        body: const Center(
          child: Text(
            'Invalid booking data.\nPlease try again.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(
                  doctorName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(specialty),
              ),
            ),

            const SizedBox(height: 16),

            ListTile(
              title: const Text('Consultation Fee'),
              trailing: Text(
                '$price SAR',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () async {
                  if (auth.userId == null) return;

                  await context.read<BookingProvider>().createBooking(
                        patientUserId: auth.userId!,
                        doctorId: doctorId,
                        doctorName: doctorName,
                        specialty: specialty,
                        day: day,
                        time: time,
                        price: price,
                      );

                  if (!context.mounted) return;

                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.paymentSuccess,
                  );
                },
                child: const Text('Confirm Payment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
