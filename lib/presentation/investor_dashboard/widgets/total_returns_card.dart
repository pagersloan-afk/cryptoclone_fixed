import 'package:ecommerce_app/presentation/investor_dashboard/dashboard_stat_card.dart';
import 'package:flutter/material.dart';

class TotalReturnsCard extends StatelessWidget {
  final double amount;
  final double growth;

  const TotalReturnsCard({
    super.key,
    required this.amount,
    required this.growth,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardStatCard(
      icon: Icons.attach_money,
      title: "Total Returns",
      value: "\$${amount.toStringAsFixed(2)}",
      growth: "${growth.toStringAsFixed(2)}% vs last month",
    );
  }
}
