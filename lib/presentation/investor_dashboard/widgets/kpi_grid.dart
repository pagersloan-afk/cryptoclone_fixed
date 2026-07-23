import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class KpiGrid extends StatelessWidget {
  final Map<String, dynamic> investor;
  final Map<String, dynamic> wallet;
  final int activeInvestments;

  const KpiGrid({
    super.key,
    required this.investor,
    required this.wallet,
    required this.activeInvestments,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final totalInvested = (wallet["lockedBalance"] ?? 0).toDouble();
    final totalReturns = (investor["totalReturns"] ?? 0).toDouble();
    final apy = (investor["apy"] ?? 0).toDouble();

    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 24,
      mainAxisSpacing: 24,
      childAspectRatio: 2.2,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _kpiCard(
          title: "Total Invested",
          value: currency.format(totalInvested),
          icon: Icons.savings,
        ),
        _kpiCard(
          title: "Active Investments",
          value: "$activeInvestments",
          icon: Icons.trending_up,
        ),
        _kpiCard(
          title: "Total Returns",
          value: currency.format(totalReturns),
          icon: Icons.pie_chart,
        ),
        _kpiCard(
          title: "Average APY",
          value: "${apy.toStringAsFixed(2)}%",
          icon: Icons.percent,
        ),
      ],
    );
  }

  Widget _kpiCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.tealAccent.withOpacity(0.25),
            blurRadius: 30,
            spreadRadius: 2,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.tealAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.tealAccent, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.tealAccent,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
