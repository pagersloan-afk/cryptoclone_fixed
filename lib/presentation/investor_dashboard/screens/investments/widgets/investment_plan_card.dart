import 'package:flutter/material.dart';
import '../investment_plan_model.dart';

class InvestmentPlanCard extends StatelessWidget {
  final InvestmentPlan plan;
  final VoidCallback onInvestNow;

  const InvestmentPlanCard({
    super.key,
    required this.plan,
    required this.onInvestNow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.tealAccent.withOpacity(0.15),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// -------------------------------------------------------------------
          /// ICON
          /// -------------------------------------------------------------------
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(plan.icon, color: Colors.tealAccent, size: 28),
          ),

          const SizedBox(height: 16),

          /// -------------------------------------------------------------------
          /// PLAN NAME
          /// -------------------------------------------------------------------
          Text(
            plan.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 6),

          /// -------------------------------------------------------------------
          /// CATEGORY
          /// -------------------------------------------------------------------
          Text(
            plan.category,
            style: const TextStyle(color: Colors.white54, fontSize: 13),
          ),

          const SizedBox(height: 14),

          /// -------------------------------------------------------------------
          /// APY + RISK + DURATION
          /// -------------------------------------------------------------------
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _infoChip("APY", "${plan.planAPY.toStringAsFixed(2)}%"),
              _infoChip("Risk", plan.riskLevel),
              _infoChip("Duration", "${plan.durationMonths}m"),
            ],
          ),

          const Spacer(),

          /// -------------------------------------------------------------------
          /// INVEST NOW BUTTON
          /// -------------------------------------------------------------------
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onInvestNow,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Invest Now",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// -------------------------------------------------------------------------
  /// Small reusable info chip
  /// -------------------------------------------------------------------------
  Widget _infoChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        "$label: $value",
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
