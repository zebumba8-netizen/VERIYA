import 'package:flutter/material.dart';

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final invoices = [
      {'id': 'INV-001', 'client': 'Thabo M', 'amount': 2500.0, 'paid': true},
      {'id': 'INV-002', 'client': 'Lerato K', 'amount': 1800.0, 'paid': false},
      {'id': 'INV-003', 'client': 'Sipho D', 'amount': 3200.0, 'paid': false},
    ];

    double totalOwed = 0;
    double totalMade = 0;
    for (var inv in invoices) {
      if (inv['paid'] == true) {
        totalMade += inv['amount'] as double;
      } else {
        totalOwed += inv['amount'] as double;
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Invoices',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Owed'),
                      Text('R ${totalOwed.toStringAsFixed(0)}',
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Made'),
                      Text('R ${totalMade.toStringAsFixed(0)}',
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...invoices.map((inv) {
            bool paid = inv['paid'] as bool;
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      paid ? Colors.green.withOpacity(0.15) : Colors.orange.withOpacity(0.15),
                  child: Icon(paid ? Icons.check : Icons.pending,
                      color: paid ? Colors.green : Colors.orange),
                ),
                title: Text('${inv['id']} - ${inv['client']}'),
                subtitle: Text(paid ? 'Paid' : 'Pending'),
                trailing: Text('R ${(inv['amount'] as double).toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            );
          }),
        ],
      ),
    );
  }
}
