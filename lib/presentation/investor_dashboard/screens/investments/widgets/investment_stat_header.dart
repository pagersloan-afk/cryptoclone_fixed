import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class InvestmentStatHeader extends StatelessWidget {
  final double totalInvested;
  final int activeCount;
  final double averageYield;
  final NumberFormat currency;
  final bool isMobile;

  const InvestmentStatHeader({
    super.key,
    required this.totalInvested,
    required this.activeCount,
    required this.averageYield,
    required this.currency,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final cards = [
      _StatCard(
        title: "Total Invested",
        value: currency.format(totalInvested),
        subtitle: "Across all investments",
      ),
      _StatCard(
        title: "Active Investments",
        value: "$activeCount",
        subtitle: "Currently generating returns",
      ),
      _StatCard(
        title: "Average Yield (APY)",
        value: "${averageYield.toStringAsFixed(2)}%",
        subtitle: "Weighted annual rate",
      ),
    ];

    if (isMobile) {
      return Column(
        children: [
          for (final card in cards) ...[card, const SizedBox(height: 12)],
        ],
      );
    }

    return Row(
      children: [
        for (final card in cards) ...[
          Expanded(child: card),
          if (card != cards.last) const SizedBox(width: 12),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.tealAccent.withOpacity(0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white38, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
