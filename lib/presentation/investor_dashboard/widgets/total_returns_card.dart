import 'package:ecommerce_app/presentation/investor_dashboard/dashboard_stat_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    return DashboardStatCard(
      icon: Icons.attach_money,
      title: "Total Returns",
      value: currency.format(amount), // ✅ formatted with comma
      growth: "${growth.toStringAsFixed(2)}% vs last month",
    );
  }
}
