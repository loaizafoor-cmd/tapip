import 'package:flutter/material.dart';

class DoctorPaymentsScreen extends StatelessWidget {
  const DoctorPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _summaryCard(primary),
          const SizedBox(height: 24),

          const Text(
            'Payment History',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          _paymentItem(
            patient: 'Ahmed Mohammed',
            amount: 5000,
            method: 'Kuraimi Wallet',
            date: '12 Oct 2024',
            status: true,
          ),

          _paymentItem(
            patient: 'Sara Khaled',
            amount: 3000,
            method: 'Jawali Pay',
            date: '11 Oct 2024',
            status: true,
          ),

          _paymentItem(
            patient: 'Mohammed Ali',
            amount: 4000,
            method: 'OneCash',
            date: '10 Oct 2024',
            status: false,
          ),
        ],
      ),
    );
  }

  // ===== Summary Card =====
  Widget _summaryCard(Color primary) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children:  [
          _SummaryItem(title: 'Total Earned', value: '12,000'),
          _SummaryItem(title: 'Paid', value: '2'),
          _SummaryItem(title: 'Pending', value: '1'),
        ],
      ),
    );
  }

  // ===== Payment Item =====
  Widget _paymentItem({
    required String patient,
    required int amount,
    required String method,
    required String date,
    required bool status,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          status ? Icons.check_circle : Icons.hourglass_bottom,
          color: status ? Colors.green : Colors.orange,
        ),
        title: Text(patient),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$method • $date'),
            Text(
              status ? 'Paid' : 'Pending',
              style: TextStyle(
                color: status ? Colors.green : Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        trailing: Text(
          '$amount YER',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(title),
      ],
    );
  }
}
