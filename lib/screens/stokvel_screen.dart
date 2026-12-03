import 'package:flutter/material.dart';

class StokvelScreen extends StatelessWidget {
  const StokvelScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stokvel')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(child: ListTile(title: Text('Family Stokvel'), subtitle: Text('R 500 / month - Payout: Dec'), trailing: Text('R 2,500 saved'))),
          ListTile(leading: CircleAvatar(child: Text('M')), title: Text('Mama'), subtitle: Text('Paid'), trailing: Icon(Icons.check_circle, color: Colors.green)),
          ListTile(leading: CircleAvatar(child: Text('A')), title: Text('Auntie'), subtitle: Text('Not yet'), trailing: Icon(Icons.pending, color: Colors.orange)),
        ],
      ),
    );
  }
}