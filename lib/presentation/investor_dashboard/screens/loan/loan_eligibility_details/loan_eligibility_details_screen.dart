import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'risk_score_section.dart';
import 'upgrade_suggestions_section.dart';
import 'tier_benefits_section.dart';
import 'collateral_requirements_section.dart';
import 'repayment_simulation_section.dart';

class LoanEligibilityDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> investor;

  const LoanEligibilityDetailsScreen({super.key, required this.investor});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final bool adminOverride = investor["adminOverride"] == true;

    final double maxLoan = adminOverride
        ? (investor["overrideMaxLoanEligible"] ?? 0).toDouble()
        : (investor["maxLoanEligible"] ?? 0).toDouble();

    final double eligibilityScore = adminOverride
        ? (investor["overrideEligibilityScore"] ?? 0).toDouble()
        : (investor["eligibilityScore"] ?? 0).toDouble();

    final double apy = adminOverride
        ? (investor["overrideApy"] ?? 0).toDouble()
        : (investor["apy"] ?? 0).toDouble();

    final double monthlyReturn = (investor["monthlyReturn"] ?? 0).toDouble();
    final double netWorth =
        double.tryParse(investor["netWorth"].toString()) ?? 0.0;
    final double income = double.tryParse(investor["income"].toString()) ?? 0.0;
    final String experience = investor["experience"] ?? "N/A";
    final String sourceOfFunds = investor["sourceOfFunds"] ?? "N/A";

    final String tier = RiskScoreSection.getTier(
      maxLoan: maxLoan,
      monthlyReturn: monthlyReturn,
      apy: apy,
      netWorth: netWorth,
      income: income,
      experience: experience,
    );

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Eligibility Details",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RiskScoreSection(
                  maxLoan: maxLoan,
                  monthlyReturn: monthlyReturn,
                  apy: apy,
                  netWorth: netWorth,
                  income: income,
                  experience: experience,
                ),

                const SizedBox(height: 20),

                UpgradeSuggestionsSection(tier: tier),

                const SizedBox(height: 20),

                TierBenefitsSection(tier: tier),

                const SizedBox(height: 20),

                CollateralRequirementsSection(tier: tier, maxLoan: maxLoan),

                const SizedBox(height: 20),

                RepaymentSimulationSection(
                  investorId: investor["investorId"],
                  currency: currency,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
