import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/doctor_time_provider.dart';

class DoctorTimeScreen extends StatefulWidget {
  const DoctorTimeScreen({super.key});

  @override
  State<DoctorTimeScreen> createState() => _DoctorTimeScreenState();
}

class _DoctorTimeScreenState extends State<DoctorTimeScreen> {
  final _dayCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    final dId = auth.doctorId;
    if (dId != null) {
      context.read<DoctorTimeProvider>().loadDoctorTimes(dId);
    }
  }

  @override
  void dispose() {
    _dayCtrl.dispose();
    _timeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();
    final provider = context.watch<DoctorTimeProvider>();

    final doctorId = auth.doctorId;

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Time Slots')),
      body: doctorId == null
          ? const Center(child: Text('Doctor account not detected.'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _dayCtrl,
                    decoration: const InputDecoration(labelText: 'Day'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _timeCtrl,
                    decoration: const InputDecoration(labelText: 'Time (e.g. 10:00)'),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_dayCtrl.text.trim().isEmpty || _timeCtrl.text.trim().isEmpty) return;

                        await provider.addTime(
                          doctorId: doctorId,
                          day: _dayCtrl.text.trim(),
                          time: _timeCtrl.text.trim(),
                        );

                        _dayCtrl.clear();
                        _timeCtrl.clear();
                      },
                      child: const Text('Add Time'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  Expanded(
                    child: provider.times.isEmpty
                        ? const Center(child: Text('No times added yet'))
                        : ListView.builder(
                            itemCount: provider.times.length,
                            itemBuilder: (context, i) {
                              final t = provider.times[i];
                              final booked = (t['isBooked'] ?? 0) == 1;

                              return ListTile(
                                title: Text('${t['day']} - ${t['time']}'),
                                subtitle: Text(booked ? 'Booked' : 'Available'),
                                trailing: booked
                                    ? const Icon(Icons.lock, color: Colors.red)
                                    : IconButton(
                                        icon: const Icon(Icons.delete),
                                        onPressed: () async {
                                          await provider.deleteTime(
                                            timeId: t['id'] as int,
                                            doctorId: doctorId,
                                          );
                                        },
                                      ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
