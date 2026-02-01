import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';

class DoctorBookingsScreen extends StatefulWidget {
  const DoctorBookingsScreen({super.key});

  @override
  State<DoctorBookingsScreen> createState() => _DoctorBookingsScreenState();
}

class _DoctorBookingsScreenState extends State<DoctorBookingsScreen> {
  bool _loading = true;
  List<Map<String, dynamic>> _bookings = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final auth = context.read<AuthProvider>();
    final bookingProvider = context.read<BookingProvider>();

    if (auth.doctorId == null) {
      setState(() => _loading = false);
      return;
    }

    _bookings = await bookingProvider.getDoctorBookings(auth.doctorId!);

    if (mounted) setState(() => _loading = false);
  }

  Future<void> _accept(int bookingId) async {
    await context.read<BookingProvider>().updateBookingStatus(
          bookingId,
          'accepted',
        );
    await _load();
  }

  Future<void> _reject(int bookingId) async {
    await context.read<BookingProvider>().updateBookingStatus(
          bookingId,
          'rejected',
        );
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _bookings.isEmpty
              ? const Center(child: Text('No bookings yet'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _bookings.length,
                  itemBuilder: (context, i) {
                    final b = _bookings[i];
                    final status = (b['status'] ?? 'pending').toString();

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        title: Text(
                          b['patientName'] ?? 'Patient',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${b['day']} • ${b['time']}',
                        ),
                        trailing: status == 'pending'
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                    ),
                                    onPressed: () =>
                                        _accept(b['id'] as int),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.cancel,
                                      color: Colors.red,
                                    ),
                                    onPressed: () =>
                                        _reject(b['id'] as int),
                                  ),
                                ],
                              )
                            : Text(
                                status,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: status == 'accepted'
                                      ? Colors.green
                                      : status == 'rejected'
                                          ? Colors.red
                                          : Colors.orange,
                                ),
                              ),
                      ),
                    );
                  },
                ),
    );
  }
}