import 'package:flutter/material.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Budget')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('This Month - R 1,250', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _budgetRow('Needs - 50%', 0.5, 'R 625', Colors.purple),
            const SizedBox(height: 12),
            _budgetRow('Wants - 30%', 0.3, 'R 375', Colors.orange),
            const SizedBox(height: 12),
            _budgetRow('Savings - 20%', 0.2, 'R 250', Colors.green),
            const SizedBox(height: 20),
            const Text('Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const ListTile(title: Text('Needs'), trailing: Text('50% - R 625')),
            const ListTile(title: Text('Wants'), trailing: Text('30% - R 375')),
            const ListTile(title: Text('Savings'), trailing: Text('20% - R 250')),
          ],
        ),
      ),
    );
  }

  Widget _budgetRow(String label, double value, String amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(label), Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: color))],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: value,
          backgroundColor: Colors.grey[200],
          color: const Color(0xFFFE306C),
          minHeight: 10,
        ),
      ],
    );
  }
}
