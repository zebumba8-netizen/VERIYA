import 'package:flutter/material.dart';

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upgrade to PRO'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.star, size: 80, color: Colors.amber),
            const SizedBox(height: 12),
            const Text('VARIA PRO',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const Text('Take your business to the next level',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),

            // FREE vs PRO
            _planCard(
              title: 'FREE',
              price: 'R0 / month',
              features: ['3 Invoices', '3 Staff in Payroll', '1 Stokvel'],
              isPro: false,
              buttonText: 'Stay on FREE',
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 16),
            _planCard(
              title: 'PRO',
              price: 'R99 / month',
              features: [
                'Unlimited Invoices',
                'Unlimited Staff in Payroll',
                'Unlimited Stokvels',
                'No Adverts',
                'Download Reports (PDF)',
              ],
              isPro: true,
              buttonText: 'UPGRADE TO PRO - R99',
              onTap: () {
                // For now, just show a message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('PRO coming soon! Payment will be here.')),
                );
              },
            ),
            const SizedBox(height: 16),
            const Text('Cancel anytime. No hidden fees.',
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _planCard({
    required String title,
    required String price,
    required List<String> features,
    required bool isPro,
    required String buttonText,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isPro ? Colors.deepPurple : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: isPro ? Colors.deepPurple : Colors.grey.shade300),
        boxShadow: isPro
            ? [BoxShadow(color: Colors.deepPurple.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isPro ? Colors.white : Colors.black)),
              if (isPro)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(20)),
                  child: const Text('MOST POPULAR',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(price,
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isPro ? Colors.white : Colors.black)),
          const SizedBox(height: 12),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(Icons.check,
                        size: 18,
                        color: isPro ? Colors.white : Colors.green),
                    const SizedBox(width: 8),
                    Text(f,
                        style: TextStyle(
                            color: isPro ? Colors.white : Colors.black)),
                  ],
                ),
              )),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isPro ? Colors.white : Colors.grey.shade200,
                padding: const EdgeInsets.all(14),
              ),
              onPressed: onTap,
              child: Text(buttonText,
                  style: TextStyle(
                      color: isPro ? Colors.deepPurple : Colors.black,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}