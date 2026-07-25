import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_invested_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/active_investments_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_returns_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/average_yield_card.dart';

class DashboardStatsRow extends StatelessWidget {
  final Map<String, dynamic> investor;
  final bool isMobile;

  const DashboardStatsRow({
    super.key,
    required this.investor,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return Column(
        children: [
          TotalInvestedCard(
            amount: (investor["totalInvested"] ?? 0.0).toDouble(),
            growth: (investor["investedGrowth"] ?? 0.0).toDouble(),
          ),
          const SizedBox(height: 16),
          ActiveInvestmentsCard(
            count: (investor["activeInvestments"] ?? 0),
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
            count: (investor["activeInvestments"] ?? 0),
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
