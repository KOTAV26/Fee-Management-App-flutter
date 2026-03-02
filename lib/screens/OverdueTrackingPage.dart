import 'package:flutter/material.dart';
import 'package:scheduler/screens/SideBar_Page.dart';

class OverdueTrackingPage extends StatelessWidget {
  const OverdueTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideBar_Page(selectedIndex: 2), // ✅ Attach drawer here
      appBar: AppBar(
        title: const Text("Overdue Tracking"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildOverdueTile("user1", "₹2000", "3 Days"),
          _buildOverdueTile("user2", "₹2500", "5 Days"),
          _buildOverdueTile("user3", "₹1800", "2 Days"),
        ],
      ),
    );
  }

  Widget _buildOverdueTile(
      String name, String dueAmount, String days) {
    return Card(
      elevation: 3,
      color: Colors.red.shade50,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.warning, color: Colors.red),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Overdue: $days"),
        trailing: Text(
          dueAmount,
          style: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}