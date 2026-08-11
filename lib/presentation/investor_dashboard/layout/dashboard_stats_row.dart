import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_invested_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/active_investments_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_returns_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/average_yield_card.dart';

class DashboardStatsRow extends StatelessWidget {
  final Map<String, dynamic> investor;
  final bool isMobile;
  final List<dynamic> investments;

  const DashboardStatsRow({
    super.key,
    required this.investor,
    required this.isMobile,
    required this.investments,
  });

  @override
  Widget build(BuildContext context) {
    // ⭐ Compute active investments from REAL Firestore data (passed from Cubit)
    final activeCount = investments
        .where((inv) => (inv["status"] ?? "active") == "active")
        .length;

    // ⭐ Compute totals from investor document
    final totalInvested = (investor["totalInvested"] ?? 0).toDouble();
    final investedGrowth = (investor["investedGrowth"] ?? 0).toDouble();

    final totalReturns = (investor["totalReturns"] ?? 0).toDouble();
    final returnsGrowth = (investor["returnsGrowth"] ?? 0).toDouble();

    final averageYield = (investor["averageYield"] ?? 0).toDouble();
    final yieldGrowth = (investor["yieldGrowth"] ?? 0).toDouble();

    final newInvestments = (investor["newInvestments"] ?? 0);

    if (isMobile) {
      return Column(
        children: [
          TotalInvestedCard(amount: totalInvested, growth: investedGrowth),
          const SizedBox(height: 16),

          ActiveInvestmentsCard(
            count: activeCount, // ⭐ FIXED — now always correct
            newCount: newInvestments,
          ),
          const SizedBox(height: 16),

          TotalReturnsCard(amount: totalReturns, growth: returnsGrowth),
          const SizedBox(height: 16),

          AverageYieldCard(apy: averageYield, growth: yieldGrowth),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: TotalInvestedCard(
            amount: totalInvested,
            growth: investedGrowth,
          ),
        ),
        const SizedBox(width: 16),

        Expanded(
          child: ActiveInvestmentsCard(
            count: activeCount, // ⭐ FIXED — now always correct
            newCount: newInvestments,
          ),
        ),
        const SizedBox(width: 16),

        Expanded(
          child: TotalReturnsCard(amount: totalReturns, growth: returnsGrowth),
        ),
        const SizedBox(width: 16),

        Expanded(
          child: AverageYieldCard(apy: averageYield, growth: yieldGrowth),
        ),
      ],
    );
  }
}
