import 'package:ecommerce_app/presentation/admin/loans/admin_loans_list.dart';
import 'package:ecommerce_app/presentation/auth/pages/signin.dart';
import 'package:ecommerce_app/common/helper/navigator/app_navigator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AdminShell extends StatelessWidget {
  final Widget child;

  const AdminShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: Row(
        children: [
          // ⭐ Sidebar
          Container(
            width: 260,
            color: const Color(0xFF1A1A1A),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Admin Panel',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                _SidebarItem(
                  icon: Icons.dashboard,
                  label: 'Dashboard',
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.account_balance_wallet,
                  label: 'Deposits',
                  onTap: () {},
                ),
                _SidebarItem(icon: Icons.key, label: 'IBM Keys', onTap: () {}),
                _SidebarItem(
                  icon: Icons.monetization_on,
                  label: 'Loans',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AdminLoansList()),
                    );
                  },
                ),
                _SidebarItem(icon: Icons.people, label: 'Users', onTap: () {}),

                const Spacer(),

                // ⭐ LOGOUT BUTTON
                _SidebarItem(
                  icon: Icons.logout,
                  label: 'Logout',
                  onTap: () => _confirmLogout(context),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),

          // ⭐ Main content area
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              color: const Color(0xFF121212),
              child: child,
            ),
          ),
        ],
      ),
    );
  }

  // ⭐ Confirmation Modal
  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'Confirm Logout',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Are you sure you want to log out?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              Navigator.pop(ctx);
              await FirebaseAuth.instance.signOut();
              AppNavigator.pushAndRemove(context, const SigninPage());
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
