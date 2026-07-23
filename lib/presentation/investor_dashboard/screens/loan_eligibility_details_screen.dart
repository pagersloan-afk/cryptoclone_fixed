import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LoanEligibilityDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> investor;

  const LoanEligibilityDetailsScreen({super.key, required this.investor});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final maxLoan = (investor["maxLoanEligible"] ?? 0).toDouble();
    final monthlyReturn = (investor["monthlyReturn"] ?? 0).toDouble();
    final apy = (investor["apy"] ?? 0).toDouble();
    final netWorth = double.tryParse(investor["netWorth"].toString()) ?? 0.0;
    final income = double.tryParse(investor["income"].toString()) ?? 0.0;
    final experience = investor["experience"] ?? "N/A";
    final sourceOfFunds = investor["sourceOfFunds"] ?? "N/A";

    // -----------------------------
    // RISK SCORING MODEL
    // -----------------------------
    double incomeScore = (income / 100000) * 100;
    double netWorthScore = (netWorth / 200000) * 100;

    double experienceScore = switch (experience.toString().toLowerCase()) {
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

    double repaymentScore =
        monthlyReturn / (maxLoan / 36) * 100; // 36-month benchmark

    double riskScore =
        (incomeScore +
            netWorthScore +
            experienceScore +
            apyScore +
            repaymentScore) /
        5;

    String riskTier = riskScore >= 85
        ? "Platinum"
        : riskScore >= 70
        ? "Gold"
        : riskScore >= 55
        ? "Silver"
        : riskScore >= 40
        ? "Bronze"
        : "Basic";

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
                _sectionTitle("Risk Score"),
                _riskScoreCard(riskScore, riskTier),
                const SizedBox(height: 20),

                _sectionTitle("Upgrade Suggestions"),
                _upgradeSuggestions(riskTier),
                const SizedBox(height: 20),

                _sectionTitle("Tier Benefits"),
                _tierBenefits(riskTier),
                const SizedBox(height: 20),

                _sectionTitle("Collateral Requirements"),
                _collateralRequirements(riskTier, maxLoan),
                const SizedBox(height: 20),

                _sectionTitle("Eligibility Summary"),
                _infoRow("Maximum Loan Eligible", currency.format(maxLoan)),
                _infoRow(
                  "Monthly Return Package",
                  currency.format(monthlyReturn),
                ),
                _infoRow("APY", "${apy.toStringAsFixed(2)}%"),
                const SizedBox(height: 20),

                _sectionTitle("Financial Profile"),
                _infoRow("Net Worth", currency.format(netWorth)),
                _infoRow("Annual Income", currency.format(income)),
                _infoRow("Experience Level", experience),
                _infoRow("Source of Funds", sourceOfFunds),
                const SizedBox(height: 20),

                _sectionTitle("Repayment Simulation"),
                _repaymentCard(
                  months: 12,
                  maxLoan: maxLoan,
                  monthlyReturn: monthlyReturn,
                  currency: currency,
                ),
                const SizedBox(height: 12),
                _repaymentCard(
                  months: 24,
                  maxLoan: maxLoan,
                  monthlyReturn: monthlyReturn,
                  currency: currency,
                ),
                const SizedBox(height: 12),
                _repaymentCard(
                  months: 36,
                  maxLoan: maxLoan,
                  monthlyReturn: monthlyReturn,
                  currency: currency,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _collateralRequirements(String tier, double maxLoan) {
    List<String> requirements;

    switch (tier.toLowerCase()) {
      case "platinum":
        requirements = [
          "Collateral generally not required.",
          "For loans above \$5M, soft collateral may be requested.",
          "Strong financial profile reduces collateral obligations.",
          "Cash-flow based underwriting is usually sufficient.",
        ];
        break;

      case "gold":
        requirements = [
          "Collateral required only for loans above \$2M.",
          "Acceptable collateral includes real estate, treasury bills, or cash equivalents.",
          "Lower collateral ratios due to strong financial stability.",
          "May qualify for collateral waivers depending on repayment strength.",
        ];
        break;

      case "silver":
        requirements = [
          "Collateral required for loans above \$1M.",
          "Real estate or investment portfolios commonly used.",
          "Collateral ratio typically ranges from 20%–40% of loan amount.",
          "Higher collateral reduces interest rate exposure.",
        ];
        break;

      case "bronze":
        requirements = [
          "Collateral required for most loan amounts.",
          "Collateral ratio typically ranges from 40%–60%.",
          "Real estate, vehicles, or investment accounts accepted.",
          "Additional guarantor may be required depending on repayment strength.",
        ];
        break;

      default: // Basic
        requirements = [
          "Collateral mandatory for all loan amounts.",
          "Collateral ratio typically ranges from 60%–80%.",
          "Real estate or high-value assets required.",
          "Guarantor strongly recommended to improve approval chances.",
        ];
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Collateral Requirements",
            style: TextStyle(
              color: Colors.tealAccent,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ...requirements.map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "• ",
                    style: TextStyle(color: Colors.tealAccent, fontSize: 14),
                  ),
                  Expanded(
                    child: Text(
                      r,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tierBenefits(String tier) {
    List<String> benefits;

    switch (tier.toLowerCase()) {
      case "platinum":
        benefits = [
          "Lowest interest rates available.",
          "Highest loan limits with priority approval.",
          "Access to premium investment opportunities.",
          "Dedicated relationship manager.",
          "Fast-track processing for all financial requests.",
        ];
        break;

      case "gold":
        benefits = [
          "Low interest rates with flexible repayment terms.",
          "High loan limits with fast approval.",
          "Access to curated investment products.",
          "Priority customer support.",
          "Reduced documentation requirements.",
        ];
        break;

      case "silver":
        benefits = [
          "Moderate interest rates.",
          "Standard loan limits with stable approval times.",
          "Access to selected investment opportunities.",
          "Standard customer support.",
          "Eligibility for tier upgrade reviews.",
        ];
        break;

      case "bronze":
        benefits = [
          "Higher interest rates but accessible loan options.",
          "Lower loan limits with basic approval speed.",
          "Basic investment access.",
          "Standard documentation requirements.",
          "Clear upgrade path to Silver tier.",
        ];
        break;

      default: // Basic
        benefits = [
          "Entry-level loan access.",
          "Higher interest rates and limited loan amounts.",
          "Basic investment access.",
          "Full documentation required.",
          "Clear upgrade path to Bronze tier.",
        ];
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Tier Benefits",
            style: TextStyle(
              color: Colors.tealAccent,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ...benefits.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "• ",
                    style: TextStyle(color: Colors.tealAccent, fontSize: 14),
                  ),
                  Expanded(
                    child: Text(
                      b,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _upgradeSuggestions(String tier) {
    List<String> suggestions;

    switch (tier.toLowerCase()) {
      case "basic":
        suggestions = [
          "Increase annual income to strengthen repayment capacity.",
          "Grow your net worth to reduce risk exposure.",
          "Improve investment experience for better scoring.",
          "Lower APY exposure to reduce risk.",
          "Increase monthly return capability.",
        ];
        break;

      case "bronze":
        suggestions = [
          "Increase net worth to improve stability.",
          "Strengthen repayment ratio by increasing monthly return.",
          "Reduce high‑risk investment exposure.",
          "Improve APY profile for better scoring.",
        ];
        break;

      case "silver":
        suggestions = [
          "Increase annual income to reach Gold tier.",
          "Grow net worth for stronger financial backing.",
          "Improve APY profile to reduce risk.",
          "Increase monthly return for better repayment strength.",
        ];
        break;

      case "gold":
        suggestions = [
          "Increase net worth to reach Platinum tier.",
          "Improve APY profile for maximum stability.",
          "Increase monthly return capacity.",
          "Maintain consistent investment performance.",
        ];
        break;

      default: // platinum
        suggestions = [
          "You already qualify for the highest tier.",
          "Maintain financial stability and repayment strength.",
          "Continue building net worth for long‑term benefits.",
        ];
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Upgrade Suggestions",
            style: TextStyle(
              color: Colors.tealAccent,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ...suggestions.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "• ",
                    style: TextStyle(color: Colors.tealAccent, fontSize: 14),
                  ),
                  Expanded(
                    child: Text(
                      s,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _riskScoreCard(double score, String tier) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Risk Tier: $tier",
            style: const TextStyle(
              color: Colors.tealAccent,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Score: ${score.toStringAsFixed(1)} / 100",
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.tealAccent,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.white70)),
          ),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _repaymentCard({
    required int months,
    required double maxLoan,
    required double monthlyReturn,
    required NumberFormat currency,
  }) {
    final totalPaid = monthlyReturn * months;
    final interest = totalPaid - maxLoan;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$months‑Month Repayment",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          _infoRow("Monthly Payment", currency.format(monthlyReturn)),
          _infoRow("Total Paid", currency.format(totalPaid)),
          _infoRow("Total Interest", currency.format(interest)),
        ],
      ),
    );
  }

  BoxDecoration _cardStyle() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.15),
          blurRadius: 20,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}
