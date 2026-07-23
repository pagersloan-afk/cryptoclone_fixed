import 'package:flutter/material.dart';

class ReturnsCard extends StatelessWidget {
  final Map<String, dynamic> investor;

  const ReturnsCard({super.key, required this.investor});

  @override
  Widget build(BuildContext context) {
    final apy = (investor["apy"] ?? 0).toDouble();
    final monthly = (investor["monthlyReturn"] ?? 0).toDouble();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: _luxuryCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Returns & Yield",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "APY: ${apy.toStringAsFixed(2)}%",
            style: const TextStyle(
              fontSize: 22,
              color: Colors.tealAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Monthly Return: \$${monthly.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  BoxDecoration _luxuryCard() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.15),
          blurRadius: 30,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }
}
