import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'VARIA',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 28),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF833AB4), Color(0xFFFE306C), Color(0xFFFF7737)],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Today', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _card('Made', 'R 1,250', Colors.green)),
                const SizedBox(width: 12),
                Expanded(child: _card('Owed to You', 'R 850', Colors.orange)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _card('Spent', 'R 400', Colors.red)),
                const SizedBox(width: 12),
                Expanded(child: _card('Saved', 'R 850', Colors.purple)),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Who Owes You', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const ListTile(
              leading: CircleAvatar(child: Text('T')),
              title: Text('Thandi'),
              subtitle: Text('Hair - R 350 - 2 days late'),
              trailing: Text('UNPAID', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ),
            const ListTile(
              leading: CircleAvatar(child: Text('S')),
              title: Text('Sipho'),
              subtitle: Text('Sneakers - R 500'),
              trailing: Text('PAID', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 4),
          Text(amount, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}
