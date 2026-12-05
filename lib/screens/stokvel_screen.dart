import 'package:flutter/material.dart';

class StokvelScreen extends StatelessWidget {
  const StokvelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stokvel')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('My Stokvel', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Family Savings Circle - 12 members'),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFE306C),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Saved', style: TextStyle(color: Colors.white)),
                  Text('R 12,500', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Your contribution: R 500 / month', style: TextStyle(color: Colors.white)),
                  Text('Next payout: 15 Dec', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Members', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const ListTile(leading: CircleAvatar(child: Text('T')), title: Text('Thandi'), trailing: Text('Paid')),
            const ListTile(leading: CircleAvatar(child: Text('S')), title: Text('Sipho'), trailing: Text('Paid')),
            const ListTile(leading: CircleAvatar(child: Text('N')), title: Text('Naledi'), trailing: Text('Pending')),
            const ListTile(leading: CircleAvatar(child: Text('K')), title: Text('Kabelo'), trailing: Text('Paid')),
          ],
        ),
      ),
    );
  }
}
