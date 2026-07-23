import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HeroPortfolioCard extends StatelessWidget {
  final Map<String, dynamic> wallet;
  final Map<String, dynamic> investor;

  const HeroPortfolioCard({
    super.key,
    required this.wallet,
    required this.investor,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final available = (wallet["availableBalance"] ?? 0).toDouble();
    final locked = (wallet["lockedBalance"] ?? 0).toDouble();
    final total = available + locked;
    final returns = (investor["totalReturns"] ?? 0).toDouble();

    return Container(
      padding: const EdgeInsets.all(28),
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
            blurRadius: 40,
            spreadRadius: 2,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Portfolio Value",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            currency.format(total),
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.tealAccent,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Total Returns: ${currency.format(returns)}",
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
