import 'package:ecommerce_app/presentation/investor_dashboard/widgets/expandable_card.dart';
import 'package:flutter/material.dart';

class CollateralRequirementsSection extends StatelessWidget {
  final String tier;
  final double maxLoan;

  const CollateralRequirementsSection({
    super.key,
    required this.tier,
    required this.maxLoan,
  });

  @override
  Widget build(BuildContext context) {
    final requirements = _getRequirements(tier);

    return ExpandableCard(
      title: "Collateral Requirements for $tier",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: requirements
            .map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  "• $r",
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  List<String> _getRequirements(String tier) {
    switch (tier.toLowerCase()) {
      case "platinum":
        return [
          "Collateral generally not required.",
          "For loans above \$5M, soft collateral may be requested.",
          "Strong financial profile reduces collateral obligations.",
          "Cash‑flow based underwriting is usually sufficient.",
        ];
      case "gold":
        return [
          "Collateral required only for loans above \$2M.",
          "Acceptable collateral includes real estate, treasury bills, or cash equivalents.",
          "Lower collateral ratios due to strong financial stability.",
          "May qualify for collateral waivers depending on repayment strength.",
        ];
      case "silver":
        return [
          "Collateral required for loans above \$1M.",
          "Real estate or investment portfolios commonly used.",
          "Collateral ratio typically ranges from 20%–40%.",
          "Higher collateral reduces interest rate exposure.",
        ];
      case "bronze":
        return [
          "Collateral required for most loan amounts.",
          "Collateral ratio typically ranges from 40%–60%.",
          "Real estate, vehicles, or investment accounts accepted.",
          "Additional guarantor may be required depending on repayment strength.",
        ];
      default:
        return [
          "Collateral mandatory for all loan amounts.",
          "Collateral ratio typically ranges from 60%–80%.",
          "Real estate or high‑value assets required.",
          "Guarantor strongly recommended to improve approval chances.",
        ];
    }
  }
}
