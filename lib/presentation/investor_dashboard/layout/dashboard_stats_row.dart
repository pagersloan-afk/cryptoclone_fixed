import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_invested_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/active_investments_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_returns_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/average_yield_card.dart';

class DashboardStatsRow extends StatelessWidget {
  final Map<String, dynamic> investor;
  final bool isMobile;
  final List<dynamic> investments; // ⭐ ADDED

  const DashboardStatsRow({
    super.key,
    required this.investor,
    required this.isMobile,
    required this.investments, // ⭐ ADDED
  });

  @override
  Widget build(BuildContext context) {
    // ⭐ Compute active investments from REAL Firestore data
    final activeCount = investments
        .where((inv) => (inv["status"] ?? "active") == "active")
        .length;

    if (isMobile) {
      return Column(
        children: [
          TotalInvestedCard(
            amount: (investor["totalInvested"] ?? 0.0).toDouble(),
            growth: (investor["investedGrowth"] ?? 0.0).toDouble(),
          ),
          const SizedBox(height: 16),
          ActiveInvestmentsCard(
            count: activeCount, // ⭐ FIXED
            newCount: (investor["newInvestments"] ?? 0),
          ),
          const SizedBox(height: 16),
          TotalReturnsCard(
            amount: (investor["totalReturns"] ?? 0.0).toDouble(),
            growth: (investor["returnsGrowth"] ?? 0.0).toDouble(),
          ),
          const SizedBox(height: 16),
          AverageYieldCard(
            apy: (investor["averageYield"] ?? 0.0).toDouble(),
            growth: (investor["yieldGrowth"] ?? 0.0).toDouble(),
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: TotalInvestedCard(
            amount: (investor["totalInvested"] ?? 0.0).toDouble(),
            growth: (investor["investedGrowth"] ?? 0.0).toDouble(),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ActiveInvestmentsCard(
            count: activeCount, // ⭐ FIXED
            newCount: (investor["newInvestments"] ?? 0),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: TotalReturnsCard(
            amount: (investor["totalReturns"] ?? 0.0).toDouble(),
            growth: (investor["returnsGrowth"] ?? 0.0).toDouble(),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: AverageYieldCard(
            apy: (investor["averageYield"] ?? 0.0).toDouble(),
            growth: (investor["yieldGrowth"] ?? 0.0).toDouble(),
          ),
        ),
      ],
    );
  }
}
