import 'package:flutter/material.dart';

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Invoices')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(title: Text('INV-001 - Thandi'), subtitle: Text('Hair - R 350'), trailing: Text('UNPAID', style: TextStyle(color: Colors.red))),
          ListTile(title: Text('INV-002 - Sipho'), subtitle: Text('Sneakers - R 500'), trailing: Text('PAID', style: TextStyle(color: Colors.green))),
          ListTile(title: Text('INV-003 - Lerato'), subtitle: Text('Nails - R 200'), trailing: Text('OVERDUE', style: TextStyle(color: Colors.orange))),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xFFE1306C),
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}