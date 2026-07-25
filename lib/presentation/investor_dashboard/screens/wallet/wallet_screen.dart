import 'package:ecommerce_app/presentation/investor_dashboard/deposit/investors_fiat_deposit_sheet.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:ecommerce_app/presentation/home/widgets/deposit_sheet.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/wallet_card.dart';
import 'package:intl/intl.dart';

/// ------------------------------------------------------------
/// SAFE DOUBLE PARSER
/// ------------------------------------------------------------
double safeDouble(dynamic value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

/// ------------------------------------------------------------
/// INVESTOR WALLET SCREEN (Mobile Responsive)
/// ------------------------------------------------------------
class InvestorWalletScreen extends StatelessWidget {
  const InvestorWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      return const Scaffold(
        backgroundColor: Color(0xFF050A1A),
        body: Center(
          child: Text(
            "User not authenticated",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Wallet", style: TextStyle(color: Colors.white)),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("Users")
            .doc(uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.tealAccent),
            );
          }

          final data = snapshot.data!.data() as Map<String, dynamic>? ?? {};

          final wallet = {
            "availableBalance": safeDouble(data["accountBalance"]),
            "lockedBalance": safeDouble(data["lockedBalance"]),
          };

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isMobile ? double.infinity : 900,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ------------------------------------------------------------
                    /// WALLET CARD (now contains the ONLY deposit button)
                    /// ------------------------------------------------------------
                    WalletCard(
                      wallet: wallet,
                      onDepositTap: () => _showDepositOptions(context),
                    ),

                    const SizedBox(height: 40),

                    const _InvestorDepositHistory(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// ------------------------------------------------------------
  /// DEPOSIT OPTIONS MODAL (Crypto / USD)
  /// ------------------------------------------------------------
  void _showDepositOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFF0A1228),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Choose Deposit Method",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const DepositSheet(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Deposit Crypto"),
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const InvestorFiatDepositSheet(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Deposit USD"),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// ------------------------------------------------------------
/// DEPOSIT HISTORY
/// ------------------------------------------------------------
final NumberFormat currencyFormatter = NumberFormat.currency(
  symbol: '\$',
  decimalDigits: 2,
);

class _InvestorDepositHistory extends StatelessWidget {
  const _InvestorDepositHistory();

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? "";

    if (uid.isEmpty) {
      return const Text(
        "User not authenticated",
        style: TextStyle(color: Colors.white70),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("deposits")
          .where("userId", isEqualTo: uid)
          .orderBy("timestamp", descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.tealAccent),
          );
        }

        final docs = snapshot.data!.docs;

        if (docs.isEmpty) {
          return const Text(
            "No deposit history yet",
            style: TextStyle(color: Colors.white54),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Deposit History",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            ...docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              final status = data["status"] ?? "pending";
              final amount = safeDouble(data["amount"]);
              final method = (data["method"] ?? "fiat")
                  .toString()
                  .toUpperCase();
              final network = data["network"] ?? "USD";

              final timestamp = (data["timestamp"] as Timestamp?)?.toDate();
              final formattedDate = timestamp != null
                  ? "${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}-${timestamp.day.toString().padLeft(2, '0')}"
                  : "";

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0A0F29), Color(0xFF0D122F)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.tealAccent.withOpacity(0.12),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Deposit ($method) via $network",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            status == "pending"
                                ? "Pending approval"
                                : "Approved",
                            style: TextStyle(
                              color: status == "pending"
                                  ? Colors.orangeAccent
                                  : Colors.greenAccent,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            currencyFormatter.format(amount),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (formattedDate.isNotEmpty)
                            Text(
                              formattedDate,
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
