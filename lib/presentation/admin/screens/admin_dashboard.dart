import 'package:ecommerce_app/presentation/admin/admin_deposit_approval_screen.dart';
import 'package:ecommerce_app/presentation/admin/kyc/admin_kyc_list.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/admin/widgets/system_wallet_editor.dart';
import 'package:ecommerce_app/presentation/admin/widgets/ibm_keys_editor.dart';
import 'package:ecommerce_app/presentation/admin/widgets/user_list_view.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // -----------------------------
          // SYSTEM WALLET EDITOR MODULE
          // -----------------------------
          const SystemWalletEditor(),
          const Divider(),

          // -----------------------------
          // IBM PRODUCT KEYS MODULE
          // -----------------------------
          const IBMKeysEditor(),
          const Divider(),

          // -----------------------------
          // APPROVE DEPOSITS BUTTON
          // -----------------------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminDepositApprovalScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.account_balance_wallet),
              label: const Text('Approve Deposits'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // -----------------------------
          // ⭐ NEW — KYC VERIFICATION BUTTON
          // -----------------------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminKycList()),
                );
              },
              icon: const Icon(Icons.verified_user),
              label: const Text('KYC Verification'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ),

          const Divider(),

          // -----------------------------
          // USER LIST MODULE
          // -----------------------------
          const SizedBox(height: 400, child: UserListView()),
        ],
      ),
    );
  }
}
