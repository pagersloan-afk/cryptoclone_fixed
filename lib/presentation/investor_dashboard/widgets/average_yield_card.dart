import 'package:ecommerce_app/presentation/investor_dashboard/dashboard_stat_card.dart';
import 'package:flutter/material.dart';

class AverageYieldCard extends StatelessWidget {
  final double apy;
  final double growth;

  const AverageYieldCard({super.key, required this.apy, required this.growth});

  @override
  Widget build(BuildContext context) {
    return DashboardStatCard(
      icon: Icons.bolt,
      title: "Average Yield (APY)",
      value: "${apy.toStringAsFixed(2)}%",
      growth: "${growth.toStringAsFixed(2)}% vs last month",
    );
  }
}
