import 'package:ecommerce_app/presentation/investor_dashboard/widgets/expandable_card.dart';
import 'package:flutter/material.dart';

class RiskScoreSection extends StatelessWidget {
  final double maxLoan;
  final double monthlyReturn;
  final double apy;
  final double netWorth;
  final double income;
  final String experience;

  const RiskScoreSection({
    super.key,
    required this.maxLoan,
    required this.monthlyReturn,
    required this.apy,
    required this.netWorth,
    required this.income,
    required this.experience,
  });

  @override
  Widget build(BuildContext context) {
    final tier = getTier(
      maxLoan: maxLoan,
      monthlyReturn: monthlyReturn,
      apy: apy,
      netWorth: netWorth,
      income: income,
      experience: experience,
    );

    final score = getScore(
      maxLoan: maxLoan,
      monthlyReturn: monthlyReturn,
      apy: apy,
      netWorth: netWorth,
      income: income,
      experience: experience,
    );

    return ExpandableCard(
      title: "Risk Tier: $tier",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Score: ${score.toStringAsFixed(1)} / 100",
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  static double getScore({
    required double maxLoan,
    required double monthlyReturn,
    required double apy,
    required double netWorth,
    required double income,
    required String experience,
  }) {
    double incomeScore = (income / 100000) * 100;
    double netWorthScore = (netWorth / 200000) * 100;

    double experienceScore = switch (experience.toLowerCase()) {
      "poor" => 20,
      "fair" => 40,
      "good" => 60,
      "very good" => 80,
      "excellent" => 100,
      _ => 50,
    };

    double apyScore = apy == 0
        ? 100
        : apy < 5
        ? 80
        : apy < 10
        ? 60
        : apy < 20
        ? 40
        : 20;

    double repaymentScore = monthlyReturn / (maxLoan / 36) * 100;

    return (incomeScore +
            netWorthScore +
            experienceScore +
            apyScore +
            repaymentScore) /
        5;
  }

  static String getTier({
    required double maxLoan,
    required double monthlyReturn,
    required double apy,
    required double netWorth,
    required double income,
    required String experience,
  }) {
    final score = getScore(
      maxLoan: maxLoan,
      monthlyReturn: monthlyReturn,
      apy: apy,
      netWorth: netWorth,
      income: income,
      experience: experience,
    );

    return score >= 85
        ? "Platinum"
        : score >= 70
        ? "Gold"
        : score >= 55
        ? "Silver"
        : score >= 40
        ? "Bronze"
        : "Basic";
  }
}
