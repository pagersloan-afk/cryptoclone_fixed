import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/loan_eligibility_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/portfolio_performance_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/asset_allocation_card.dart';

class DashboardPortfolioRow extends StatelessWidget {
  final Map<String, dynamic> investor;
  final bool isMobile;

  const DashboardPortfolioRow({
    super.key,
    required this.investor,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return Column(
        children: [
          LoanEligibilityCard(investor: investor),
          const SizedBox(height: 16),
          PortfolioPerformanceCard(portfolio: investor),
          const SizedBox(height: 16),
          AssetAllocationCard(allocation: investor["assetAllocation"] ?? {}),
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: LoanEligibilityCard(investor: investor)),
        const SizedBox(width: 16),
        Expanded(child: PortfolioPerformanceCard(portfolio: investor)),
        const SizedBox(width: 16),
        Expanded(
          child: AssetAllocationCard(
            allocation: investor["assetAllocation"] ?? {},
          ),
        ),
      ],
    );
  }
}
