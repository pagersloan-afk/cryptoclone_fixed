import 'package:ecommerce_app/presentation/investor_dashboard/dashboard_stat_card.dart';
import 'package:flutter/material.dart';

class TotalInvestedCard extends StatelessWidget {
  final double amount;
  final double growth;

  const TotalInvestedCard({
    super.key,
    required this.amount,
    required this.growth,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardStatCard(
      icon: Icons.pie_chart,
      title: "Total Invested",
      value: "\$${amount.toStringAsFixed(2)}",
      growth: "${growth.toStringAsFixed(2)}% vs last month",
    );
  }
}
