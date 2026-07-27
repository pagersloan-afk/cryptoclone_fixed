import 'package:ecommerce_app/presentation/investor_dashboard/widgets/expandable_card.dart';
import 'package:flutter/material.dart';

class UpgradeSuggestionsSection extends StatelessWidget {
  final String tier;

  const UpgradeSuggestionsSection({super.key, required this.tier});

  @override
  Widget build(BuildContext context) {
    final suggestions = _getSuggestions(tier);

    return ExpandableCard(
      title: "Upgrade Suggestions",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: suggestions
            .map(
              (s) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  "• $s",
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  List<String> _getSuggestions(String tier) {
    switch (tier.toLowerCase()) {
      case "basic":
        return [
          "Increase annual income to strengthen repayment capacity.",
          "Grow your net worth to reduce risk exposure.",
          "Improve investment experience for better scoring.",
          "Lower APY exposure to reduce risk.",
          "Increase monthly return capability.",
        ];
      case "bronze":
        return [
          "Increase net worth to improve stability.",
          "Strengthen repayment ratio by increasing monthly return.",
          "Reduce high‑risk investment exposure.",
          "Improve APY profile for better scoring.",
        ];
      case "silver":
        return [
          "Increase annual income to reach Gold tier.",
          "Grow net worth for stronger financial backing.",
          "Improve APY profile to reduce risk.",
          "Increase monthly return for better repayment strength.",
        ];
      case "gold":
        return [
          "Increase net worth to reach Platinum tier.",
          "Improve APY profile for maximum stability.",
          "Increase monthly return capacity.",
          "Maintain consistent investment performance.",
        ];
      default:
        return [
          "You already qualify for the highest tier.",
          "Maintain financial stability and repayment strength.",
          "Continue building net worth for long‑term benefits.",
        ];
    }
  }
}
