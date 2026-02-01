import 'package:flutter/material.dart';

class DoctorAppointmentsScreen extends StatefulWidget {
  const DoctorAppointmentsScreen({super.key});

  @override
  State<DoctorAppointmentsScreen> createState() =>
      _DoctorAppointmentsScreenState();
}

class _DoctorAppointmentsScreenState
    extends State<DoctorAppointmentsScreen> {
  final List<Map<String, dynamic>> appointments = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Appointments')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: _openAddSheet,
      ),
      body: appointments.isEmpty
          ? const Center(child: Text('No appointments yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: appointments.length,
              itemBuilder: (_, i) {
                final a = appointments[i];
                return Card(
                  child: ListTile(
                    title: Text(a['patient']),
                    subtitle: Text('${a['date']} • ${a['time']}'),
                    trailing: Icon(
                      a['paid']
                          ? Icons.check_circle
                          : Icons.cancel,
                      color: a['paid'] ? Colors.green : Colors.red,
                    ),
                  ),
                );
              },
            ),
    );
  }

  void _openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddAppointmentSheet(
        onAdd: (data) {
          setState(() => appointments.add(data));
        },
      ),
    );
  }
}

/* - Bottom Sheet - */

class AddAppointmentSheet extends StatefulWidget {
  final Function(Map<String, dynamic>) onAdd;
  const AddAppointmentSheet({super.key, required this.onAdd});

  @override
  State<AddAppointmentSheet> createState() => _AddAppointmentSheetState();
}

class _AddAppointmentSheetState extends State<AddAppointmentSheet> {
  final patientController = TextEditingController();
  DateTime? date;
  TimeOfDay? time;
  bool paid = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Add Appointment',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          TextField(
            controller: patientController,
            decoration: const InputDecoration(
              labelText: 'Patient Name',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 12),

          ListTile(
            leading: const Icon(Icons.date_range),
            title: Text(
              date == null
                  ? 'Select Date'
                  : '${date!.day}/${date!.month}/${date!.year}',
            ),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2030),
              );
              if (d != null) setState(() => date = d);
            },
          ),

          ListTile(
            leading: const Icon(Icons.access_time),
            title: Text(
              time == null ? 'Select Time' : time!.format(context),
            ),
            onTap: () async {
              final t = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (t != null) setState(() => time = t);
            },
          ),

          SwitchListTile(
            title: const Text('Paid'),
            value: paid,
            onChanged: (v) => setState(() => paid = v),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (patientController.text.isEmpty ||
                    date == null ||
                    time == null) return;

                widget.onAdd({
                  'patient': patientController.text,
                  'date':
                      '${date!.day}/${date!.month}/${date!.year}',
                  'time': time!.format(context),
                  'paid': paid,
                });

                Navigator.pop(context);
              },
              child: const Text('Confirm'),
            ),
          ),
        ],
      ),
    );
  }
}
