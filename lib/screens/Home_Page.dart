import 'package:flutter/material.dart';
import 'package:scheduler/screens/SideBar_Page.dart';
import 'package:scheduler/themes/Base_UI_Class.dart';
import 'package:scheduler/screens/MonthlyFeeCollectionPage.dart';

class Home_Page extends StatelessWidget {
  const Home_Page({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      
      drawer: const SideBar_Page(selectedIndex: 0),

      appBar: AppBar(
        title: const Text("Home"),
        titleTextStyle: AppTextStyles.secondaryheading.copyWith(color: Colors.white),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Appcolors.secondaryColor,
      ),

      
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              
              const SizedBox(height: 20),

              /// Summary Cards Row 1
              Row(
                children: [
                  Expanded(
                    child: _buildSummaryCard(
                      title: "Total Students",
                      value: "250",
                      color: Colors.blue,
                      icon: Icons.people,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildSummaryCard(
                      title: "Total Amount",
                      value: "₹4,50,000",
                      color: Colors.green,
                      icon: Icons.currency_rupee,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              /// Summary Cards Row 2
              Row(
                children: [
                  Expanded(
                    child: _buildSummaryCard(
                      title: "Total Due",
                      value: "₹75,000",
                      color: Colors.red,
                      icon: Icons.warning,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildSummaryCard(
                      title: "Today Collection",
                      value: "₹12,000",
                      color: Colors.orange,
                      icon: Icons.today,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// Revenue Section
              const Text(
                "Monthly Fee Collection",
                style: AppTextStyles.secondaryheading,
              ),

              const SizedBox(height: 10),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const MonthlyFeeCollectionPage(),
              ),

              const SizedBox(height: 30),

              /// Latest Payments
              const Text(
                "Latest Payments",
                style: AppTextStyles.secondaryheading,
              ),

              const SizedBox(height: 10),

              _buildRecentPayment("user1", "₹2000", "Paid"),
              _buildRecentPayment("user2", "₹3000", "Paid"),
              _buildRecentPayment("user3", "₹2500", "Due"),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildSummaryCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Text(title, style: AppTextStyles.bodyText),
        ],
      ),
    );
  }

  static Widget _buildRecentPayment(
      String name, String amount, String status) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              Appcolors.primaryColor.withOpacity(0.2),
          child: Text(name[0]),
        ),
        title: Text(name),
        subtitle: Text(amount),
        trailing: Text(
          status,
          style: TextStyle(
            color: status == "Paid"
                ? Colors.green
                : Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}