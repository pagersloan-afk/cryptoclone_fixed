import 'package:ecommerce_app/presentation/investor_dashboard/dashboard_stat_card.dart';
import 'package:flutter/material.dart';

class ActiveInvestmentsCard extends StatelessWidget {
  final int count;
  final int newCount;

  const ActiveInvestmentsCard({
    super.key,
    required this.count,
    required this.newCount,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardStatCard(
      icon: Icons.trending_up,
      title: "Active Investments",
      value: "$count",
      growth: "$newCount new vs last month",
    );
  }
}
