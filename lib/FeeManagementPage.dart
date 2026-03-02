import 'package:flutter/material.dart';

import 'package:scheduler/screens/PaymentHistoryPage.dart';
import 'package:scheduler/screens/OverdueTrackingPage.dart';



class FeeManagementPage extends StatelessWidget {
  const FeeManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fee Management")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildOptionCard(
              context,
              title: "Payment History",
              icon: Icons.history,
              color: Colors.green,
              page: const PaymentHistoryPage(),
              onTap: () {
            Navigator.pushNamed(context, '/PaymentHistoryPage');
          },
            ),
            const SizedBox(height: 20),
            _buildOptionCard(
              context,
              title: "Overdue Tracking",
              icon: Icons.warning,
              color: Colors.red,
              page: const OverdueTrackingPage(),
              onTap: () {
            Navigator.pushNamed(context, '/OverdueTrackingPage');
          },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Color color,
      required VoidCallback onTap,
      required Widget page}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Card(
        elevation: 4,
        child: ListTile(
          leading: Icon(icon, color: color),
          title: Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          trailing: const Icon(Icons.arrow_forward_ios),
          
        ),
      ),
    );
  }
}