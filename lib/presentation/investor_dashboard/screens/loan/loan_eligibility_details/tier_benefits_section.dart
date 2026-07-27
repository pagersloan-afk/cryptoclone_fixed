import 'package:ecommerce_app/presentation/investor_dashboard/widgets/expandable_card.dart';
import 'package:flutter/material.dart';

class TierBenefitsSection extends StatelessWidget {
  final String tier;

  const TierBenefitsSection({super.key, required this.tier});

  @override
  Widget build(BuildContext context) {
    final benefits = _getBenefits(tier);

    return ExpandableCard(
      title: "Tier Benefits",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: benefits
            .map(
              (b) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  "• $b",
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  List<String> _getBenefits(String tier) {
    switch (tier.toLowerCase()) {
      case "platinum":
        return [
          "Lowest interest rates available.",
          "Highest loan limits with priority approval.",
          "Access to premium investment opportunities.",
          "Dedicated relationship manager.",
          "Fast‑track processing for all financial requests.",
        ];
      case "gold":
        return [
          "Low interest rates with flexible repayment terms.",
          "High loan limits with fast approval.",
          "Access to curated investment products.",
          "Priority customer support.",
          "Reduced documentation requirements.",
        ];
      case "silver":
        return [
          "Moderate interest rates.",
          "Standard loan limits with stable approval times.",
          "Access to selected investment opportunities.",
          "Standard customer support.",
          "Eligibility for tier upgrade reviews.",
        ];
      case "bronze":
        return [
          "Higher interest rates but accessible loan options.",
          "Lower loan limits with basic approval speed.",
          "Basic investment access.",
          "Standard documentation requirements.",
          "Clear upgrade path to Silver tier.",
        ];
      default:
        return [
          "Entry‑level loan access.",
          "Higher interest rates and limited loan amounts.",
          "Basic investment access.",
          "Full documentation required.",
          "Clear upgrade path to Bronze tier.",
        ];
    }
  }
}
