import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

import 'investment_plan_model.dart';
import 'investment_creation_screen.dart';
import 'widgets/investment_plan_card.dart';

/// ============================================================================
/// ENTRY POINT — InvestmentOverviewScreen
/// ============================================================================
class InvestmentOverviewScreen extends StatelessWidget {
  final String investorId;

  const InvestmentOverviewScreen({super.key, required this.investorId});

  @override
  Widget build(BuildContext context) {
    return InvestorLoader(investorId: investorId);
  }
}

/// ============================================================================
/// MODULE 1 — Load Investor Profile
/// ============================================================================
class InvestorLoader extends StatelessWidget {
  final String investorId;

  const InvestorLoader({super.key, required this.investorId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection("Investors")
          .doc(investorId)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _loadingScreen();
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return _errorScreen("Investor profile not found.");
        }

        final investorData = snapshot.data!.data() as Map<String, dynamic>;

        return InvestorInvestmentsLoader(
          investorId: investorId,
          investorData: investorData,
        );
      },
    );
  }

  Widget _loadingScreen() {
    return const Scaffold(
      backgroundColor: Color(0xFF050A1A),
      body: Center(child: CircularProgressIndicator(color: Colors.tealAccent)),
    );
  }

  Widget _errorScreen(String message) {
    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      body: Center(
        child: Text(message, style: const TextStyle(color: Colors.white70)),
      ),
    );
  }
}

/// ============================================================================
/// MODULE 2 — Load Investor Investments (LIVE)
/// ============================================================================
class InvestorInvestmentsLoader extends StatelessWidget {
  final String investorId;
  final Map<String, dynamic> investorData;

  const InvestorInvestmentsLoader({
    super.key,
    required this.investorId,
    required this.investorData,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("Investments")
          .where("investorId", isEqualTo: investorId)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: Color(0xFF050A1A),
            body: Center(
              child: CircularProgressIndicator(color: Colors.tealAccent),
            ),
          );
        }

        final investments = snapshot.data!.docs
            .map((d) => d.data() as Map<String, dynamic>)
            .toList();

        return InvestmentOverviewContent(
          investorId: investorId,
          investorData: investorData,
          investments: investments,
        );
      },
    );
  }
}

/// ============================================================================
/// MODULE 3 — Main Overview Content
/// ============================================================================
class InvestmentOverviewContent extends StatelessWidget {
  final String investorId;
  final Map<String, dynamic> investorData;
  final List<Map<String, dynamic>> investments;

  const InvestmentOverviewContent({
    super.key,
    required this.investorId,
    required this.investorData,
    required this.investments,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    // ⭐ Extract investor metrics
    final double portfolioValue = (investorData["portfolioValue"] ?? 0)
        .toDouble();

    final double totalInvested = (investorData["totalInvested"] ?? 0)
        .toDouble();

    final double totalReturns = (investorData["totalReturns"] ?? 0).toDouble();

    final double eligibilityScore =
        (investorData["overrideEligibilityScore"] ??
                investorData["eligibilityScore"] ??
                0)
            .toDouble();

    // ⭐ Correct Effective APY (portfolio yield)
    final double effectiveApy = (investorData["averageYield"] ?? 0).toDouble();

    // ⭐ Compute active investments LIVE
    final int activeInvestments = investments
        .where((inv) => (inv["status"] ?? "active") == "active")
        .length;

    final double investorBalance = portfolioValue;

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF050A1A),
        elevation: 0,
        title: const Text(
          "Investment Opportunities",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isMobile ? double.infinity : 1100,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Explore Investment Plans",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Choose a plan to learn more and start investing.",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 24),

                InvestorSummaryHeader(
                  portfolioValue: portfolioValue,
                  totalInvested: totalInvested,
                  totalReturns: totalReturns,
                  activeInvestments: activeInvestments,
                  effectiveApy: effectiveApy,
                  eligibilityScore: eligibilityScore,
                ).animate().fade(duration: 600.ms).moveY(begin: 16, end: 0),

                const SizedBox(height: 24),

                Expanded(
                  child: GridView.builder(
                    itemCount: InvestmentPlans.all.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isMobile ? 1 : 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: isMobile ? 1.4 : 1.35,
                    ),
                    itemBuilder: (context, index) {
                      final plan = InvestmentPlans.all[index];

                      return InvestmentPlanCard(
                            plan: plan,
                            onInvestNow: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => InvestmentCreationScreen(
                                    investorId: investorId,
                                    plan: plan,
                                    investorBalance: investorBalance,
                                  ),
                                ),
                              );
                            },
                          )
                          .animate()
                          .fade(duration: 500.ms, delay: (index * 80).ms)
                          .moveY(begin: 12, end: 0);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ============================================================================
/// MODULE 4 — Summary Header
/// ============================================================================
class InvestorSummaryHeader extends StatelessWidget {
  final double portfolioValue;
  final double totalInvested;
  final double totalReturns;
  final int activeInvestments;
  final double effectiveApy;
  final double eligibilityScore;

  const InvestorSummaryHeader({
    super.key,
    required this.portfolioValue,
    required this.totalInvested,
    required this.totalReturns,
    required this.activeInvestments,
    required this.effectiveApy,
    required this.eligibilityScore,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F29),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Wrap(
        spacing: 16,
        runSpacing: 12,
        children: [
          SummaryChip("Portfolio Value", currency.format(portfolioValue)),
          SummaryChip("Total Invested", currency.format(totalInvested)),
          SummaryChip("Total Returns", currency.format(totalReturns)),
          SummaryChip("Active Investments", "$activeInvestments"),
          SummaryChip("Effective APY", "${effectiveApy.toStringAsFixed(2)}%"),
          SummaryChip(
            "Eligibility Score",
            "${eligibilityScore.toStringAsFixed(2)}",
          ),
        ],
      ),
    );
  }
}

/// ============================================================================
/// MODULE 5 — Reusable Summary Chip
/// ============================================================================
class SummaryChip extends StatelessWidget {
  final String label;
  final String value;

  const SummaryChip(this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
