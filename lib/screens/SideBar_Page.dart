import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:scheduler/themes/Base_UI_Class.dart';
import 'package:scheduler/screens/LoginPage.dart';

class SideBar_Page extends StatefulWidget {
  final int selectedIndex;

  const SideBar_Page({super.key, required this.selectedIndex});

  @override
  State<SideBar_Page> createState() => _SideBar_PageState();
}

class _SideBar_PageState extends State<SideBar_Page> {
  String firstName = "";
  String email = "";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      email = user.email ?? "";

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        setState(() {
          firstName = doc['firstName'] ?? "";
        });
      }
    }
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String text,
    required int index,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      selected: widget.selectedIndex == index,
      selectedTileColor: Color.fromARGB(255, 101, 143, 252),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75,
      child: SafeArea(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(
                firstName.isEmpty ? "Loading..." : firstName,
              ),
              accountEmail: Text(
                email.isEmpty ? "Loading..." : email,
              ),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person, size: 30),
              ),
              decoration: const BoxDecoration(
                color: Appcolors.secondaryColor,
              ),
            ),

            /// HOME
            _buildDrawerItem(
              context,
              icon: Icons.home,
              text: "Home",
              index: 1,
              onTap: () {
                Navigator.pushReplacementNamed(context, '/Home');
              },
            ),

            /// FINANCIALS
            ExpansionTile(
              leading: const Icon(Icons.account_balance_wallet),
              title: const Text("Financials"),
              children: [
                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text("Payment History"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacementNamed(
                        context, '/PaymentHistoryPage');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.warning),
                  title: const Text("Overdue Tracking"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacementNamed(
                        context, '/OverdueTrackingPage');
                  },
                ),
              ],
            ),

            /// NOTIFICATIONS
            _buildDrawerItem(
              context,
              icon: Icons.notifications,
              text: "Notifications",
              index: 2,
              onTap: () {
                Navigator.pushReplacementNamed(context, '/Notifications');
              },
            ),

            /// SETTINGS
            _buildDrawerItem(
              context,
              icon: Icons.settings,
              text: "Settings",
              index: 3,
              onTap: () {
                Navigator.pushReplacementNamed(context, '/Settings');
              },
            ),

            const Spacer(),
            const Divider(),

            /// LOGOUT
            ListTile(
              leading: const Icon(Icons.logout,
                  color: Color.fromARGB(255, 101, 143, 252)),
              title: const Text(
                "Logout",
                style: TextStyle(
                  color: Color.fromARGB(255, 101, 143, 252),
                ),
              ),
              onTap: () async {
                await FirebaseAuth.instance.signOut();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}