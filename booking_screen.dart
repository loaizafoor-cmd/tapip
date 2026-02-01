import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import 'widgets/patient_bottom_nav.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _date;
  TimeOfDay? _time;

  String _fmtDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    // ✅ بدون cast قاتل
    final Object? rawArgs = ModalRoute.of(context)?.settings.arguments;
    final Map<String, dynamic> args =
        rawArgs is Map ? Map<String, dynamic>.from(rawArgs) : {};

    final int doctorId = (args['doctorId'] as num?)?.toInt() ?? 0;
    final String doctorName =
        (args['doctorName'] ?? '').toString();
    final String specialty =
        (args['specialty'] ?? '').toString();
    final double price =
        (args['price'] as num?)?.toDouble() ?? 0.0;

    final primary = Theme.of(context).colorScheme.primary;

    // ✅ حماية نهائية
    if (doctorId == 0 || doctorName.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Book Appointment')),
        body: const Center(
          child: Text(
            'No doctor selected.\nPlease go back and choose a doctor.',
            textAlign: TextAlign.center,
          ),
        ),
        bottomNavigationBar: const PatientBottomNav(currentIndex: 2),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 26, child: Icon(Icons.person)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctorName,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                      Text(
                        specialty,
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                Text(
                  '$price SAR',
                  style: TextStyle(
                      color: primary, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 24),

            ListTile(
              leading: Icon(Icons.calendar_today, color: primary),
              title: Text(
                  _date == null ? 'Select Date' : _fmtDate(_date!)),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) setState(() => _date = picked);
              },
            ),

            ListTile(
              leading: Icon(Icons.access_time, color: primary),
              title:
                  Text(_time == null ? 'Select Time' : _time!.format(context)),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (picked != null) setState(() => _time = picked);
              },
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: (_date == null || _time == null)
                    ? null
                    : () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.payment,
                          arguments: {
                            'doctorId': doctorId,
                            'doctorName': doctorName,
                            'specialty': specialty,
                            'price': price,
                            'day': _fmtDate(_date!),
                            'time': _time!.format(context),
                          },
                        );
                      },
                child: const Text(
                  'Confirm Booking',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const PatientBottomNav(currentIndex: 2),
    );
  }
}
