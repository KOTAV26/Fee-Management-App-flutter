import 'package:flutter/material.dart';
import 'package:scheduler/screens/SideBar_Page.dart';

class PaymentHistoryPage extends StatelessWidget {
  const PaymentHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideBar_Page(selectedIndex: 1),  // ✅ Attach drawer here
      appBar: AppBar(
        title: const Text("Payment History"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPaymentTile("user1", "₹2000", "12 Feb 2026", "10:30 AM"),
          _buildPaymentTile("user2", "₹3000", "11 Feb 2026", "05:15 PM"),
          _buildPaymentTile("user3", "₹2500", "10 Feb 2026", "04:20 PM"),
        ],
      ),
    );
  }

  Widget _buildPaymentTile(
      String name, String amount, String date, String time) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(name[0]),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Date: $date\nTime: $time"),
        trailing: Text(
          amount,
          style: const TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}