import 'package:ecommerce_app/presentation/investor_dashboard/investor_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import 'widgets/investment_stat_header.dart';
import 'widgets/investment_list_view.dart';

class InvestmentsScreen extends StatelessWidget {
  final String investorId;

  const InvestmentsScreen({super.key, required this.investorId});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),

      // ⭐ BACK BUTTON ADDED HERE
      appBar: AppBar(
        backgroundColor: const Color(0xFF050A1A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => InvestorDashboardPage(userId: investorId),
              ),
            );
          },
        ),

        title: const Text(
          "Your Investments",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("Investments")
            .where("investorId", isEqualTo: investorId)
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.tealAccent),
            );
          }

          final docs = snapshot.data!.docs;
          final investments = docs
              .map((d) => d.data() as Map<String, dynamic>)
              .toList();

          final totalInvested = investments.fold<double>(
            0.0,
            (sum, inv) => sum + (inv["amount"] ?? 0.0).toDouble(),
          );

          final activeCount = investments
              .where((inv) => (inv["status"] ?? "active") == "active")
              .length;

          final averageYield = investments.isEmpty
              ? 0.0
              : investments.fold<double>(
                      0.0,
                      (sum, inv) => sum + (inv["planAPY"] ?? 0.0).toDouble(),
                    ) /
                    investments.length;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isMobile ? double.infinity : 1100,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InvestmentStatHeader(
                      totalInvested: totalInvested,
                      activeCount: activeCount,
                      averageYield: averageYield,
                      currency: currency,
                      isMobile: isMobile,
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: InvestmentListView(
                        investments: investments,
                        currency: currency,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
