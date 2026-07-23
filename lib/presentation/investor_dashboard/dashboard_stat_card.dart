import 'package:flutter/material.dart';

class DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String growth;
  final IconData icon; // ⭐ NEW

  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.growth,
    required this.icon, // ⭐ NEW
  });

  bool get isNegative => growth.contains('-');

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20), // reduced from 24
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.tealAccent.withOpacity(0.25),
            blurRadius: 28, // slightly reduced
            spreadRadius: 1,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ⭐ ICON + TITLE ROW (GiftPay style)
          Row(
            children: [
              Icon(
                icon,
                color: Colors.tealAccent,
                size: 28, // smaller icon
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14, // reduced from 18
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ⭐ VALUE (GiftPay style)
          Text(
            value,
            style: const TextStyle(
              fontSize: 24, // reduced from 32
              fontWeight: FontWeight.bold,
              color: Colors.tealAccent,
            ),
          ),

          const SizedBox(height: 6),

          // ⭐ GROWTH (dynamic color + smaller font)
          Row(
            children: [
              Icon(
                isNegative ? Icons.arrow_downward : Icons.arrow_upward,
                color: isNegative ? Colors.redAccent : Colors.greenAccent,
                size: 14, // reduced from 18
              ),
              const SizedBox(width: 6),
              Text(
                growth,
                style: TextStyle(
                  fontSize: 12, // reduced from 14
                  color: isNegative ? Colors.redAccent : Colors.greenAccent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
