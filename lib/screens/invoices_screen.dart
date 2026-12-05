import 'package:flutter/material.dart';

class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  List<Map<String, dynamic>> invoices = [
    {'id': 'INV-001', 'client': 'Thandi - Spaza Shop', 'amount': 1250.0, 'paid': true},
    {'id': 'INV-002', 'client': 'Sipho - Design Work', 'amount': 850.0, 'paid': false},
    {'id': 'INV-003', 'client': 'Lerato - Hair', 'amount': 600.0, 'paid': false},
  ];

  double get totalOwed {
    double total = 0;
    for (final i in invoices) {
      if (i['paid'] == false) {
        total += (i['amount'] as double);
      }
    }
    return total;
  }

  double get totalMade {
    double total = 0;
    for (final i in invoices) {
      if (i['paid'] == true) {
        total += (i['amount'] as double);
      }
    }
    return total;
  }

  void _addInvoice() {
    setState(() {
      invoices.add({
        'id': 'INV-00${invoices.length + 1}',
        'client': 'New Client',
        'amount': 500.0,
        'paid': false,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Invoices')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _card(
                    'Made',
                    'R ${totalMade.toStringAsFixed(0)}',
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _card(
                    'Owed',
                    'R ${totalOwed.toStringAsFixed(0)}',
                    Colors.orange,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: invoices.length,
              itemBuilder: (context, index) {
                final inv = invoices[index];
                final bool isPaid = inv['paid'] as bool;
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text((inv['id'] as String).split('-')[1]),
                    ),
                    title: Text('${inv['id']} - ${inv['client']}'),
                    subtitle: Text(
                      'R ${(inv['amount'] as double).toStringAsFixed(0)}',
                    ),
                    trailing: Chip(
                      label: Text(isPaid ? 'PAID' : 'UNPAID'),
                      backgroundColor:
                          isPaid ? Colors.green[100] : Colors.orange[100],
                    ),
                    onTap: () {
                      setState(() {
                        inv['paid'] = !isPaid;
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addInvoice,
        backgroundColor: const Color(0xFFFE306C),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _card(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(label),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
