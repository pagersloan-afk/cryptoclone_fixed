import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'investment_status_chip.dart';

class InvestmentListView extends StatelessWidget {
  final List<Map<String, dynamic>> investments;
  final NumberFormat currency;

  const InvestmentListView({
    super.key,
    required this.investments,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    if (investments.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF0A0F29),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text(
            "No investments yet.\nStart investing to see them here.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F29),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Active Investments",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: investments.length,
              separatorBuilder: (_, __) =>
                  const Divider(color: Colors.white12, height: 1),
              itemBuilder: (_, index) {
                final inv = investments[index];

                final name = inv["name"] ?? "Unnamed Investment";
                final type = inv["type"] ?? "N/A";
                final amount = currency.format(
                  (inv["amount"] ?? 0.0).toDouble(),
                );
                final planAPY = (inv["planAPY"] ?? 0.0)
                    .toDouble()
                    .toStringAsFixed(2);
                final maturity = inv["maturityDate"] ?? "N/A";
                final status = inv["status"] ?? "active";

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                  title: Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    "$type • APY $planAPY% • Maturity: $maturity",
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        amount,
                        style: const TextStyle(
                          color: Colors.tealAccent,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      InvestmentStatusChip(status: status),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
