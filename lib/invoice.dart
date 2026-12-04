import 'package:flutter/material.dart';

class InvoicePage extends StatefulWidget {
  const InvoicePage({super.key});

  @override
  State<InvoicePage> createState() => _InvoicePageState();
}

class _InvoicePageState extends State<InvoicePage> {
  final List<Map<String, dynamic>> invoices = [
    {'name': 'Spaza Shop - Stock', 'amount': 2500.0, 'paid': true},
    {'name': 'Client - Design Work', 'amount': 1500.0, 'paid': false},
  ];

  final _nameController = TextEditingController();
  final _amountController = TextEditingController();

  double get totalUnpaid {
    double total = 0;
    for (var inv in invoices) {
      if (!inv['paid']) total += inv['amount'];
    }
    return total;
  }

  void _addInvoice() {
    if (_nameController.text.isEmpty || _amountController.text.isEmpty) return;
    setState(() {
      invoices.add({
        'name': _nameController.text,
        'amount': double.tryParse(_amountController.text) ?? 0,
        'paid': false,
      });
      _nameController.clear();
      _amountController.clear();
    });
    Navigator.pop(context);
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Invoice'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'For what?'),
            ),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount R'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: _addInvoice, child: const Text('Add')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VERIYA - Invoices')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.green.shade100,
            child: Column(
              children: [
                const Text('Money Owed To You', style: TextStyle(fontSize: 16)),
                Text('R ${totalUnpaid.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: invoices.length,
              itemBuilder: (context, index) {
                final inv = invoices[index];
                return ListTile(
                  leading: Icon(inv['paid'] ? Icons.check_circle : Icons.pending,
                      color: inv['paid'] ? Colors.green : Colors.orange),
                  title: Text(inv['name']),
                  subtitle: Text(inv['paid'] ? 'Paid' : 'Unpaid'),
                  trailing: Text('R ${inv['amount'].toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    setState(() {
                      inv['paid'] = !inv['paid'];
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}