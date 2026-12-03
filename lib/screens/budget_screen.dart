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
          children: [
            LinearProgressIndicator(value: 0.5, backgroundColor: Colors.grey[200], color: Color(0xFFE1306C), minHeight: 12),
            SizedBox(height: 16),
            ListTile(title: Text('Business'), trailing: Text('50% - R 625')),
            ListTile(title: Text('Me'), trailing: Text('30% - R 375')),
            ListTile(title: Text('Savings'), trailing: Text('20% - R 250')),
          ],
        ),
      ),
    );
  }
}