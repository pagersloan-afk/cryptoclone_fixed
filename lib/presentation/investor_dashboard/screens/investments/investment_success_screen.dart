import 'package:flutter/material.dart';
import 'investments_screen.dart';

class InvestmentSuccessScreen extends StatelessWidget {
  final String investorId;
  final String planName;
  final double amount;
  final double expectedReturn;

  const InvestmentSuccessScreen({
    super.key,
    required this.investorId,
    required this.planName,
    required this.amount,
    required this.expectedReturn,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// ---------------------------------------------------------------
                /// SUCCESS ICON
                /// ---------------------------------------------------------------
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.tealAccent.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: Colors.tealAccent,
                    size: 80,
                  ),
                ),

                const SizedBox(height: 24),

                /// ---------------------------------------------------------------
                /// TITLE
                /// ---------------------------------------------------------------
                const Text(
                  "Investment Successful!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 12),

                /// ---------------------------------------------------------------
                /// DESCRIPTION
                /// ---------------------------------------------------------------
                Text(
                  "Your investment in $planName has been confirmed.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 15),
                ),

                const SizedBox(height: 24),

                /// ---------------------------------------------------------------
                /// SUMMARY CARD
                /// ---------------------------------------------------------------
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF0A0F29),
                        Color(0xFF0D122F),
                        Color(0xFF0F1536),
                      ],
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
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _summaryRow(
                        "Amount Invested",
                        "\$${amount.toStringAsFixed(2)}",
                      ),
                      const SizedBox(height: 12),
                      _summaryRow(
                        "Expected Return",
                        "\$${expectedReturn.toStringAsFixed(2)}",
                      ),
                      const SizedBox(height: 12),
                      _summaryRow("Plan", planName),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                /// ---------------------------------------------------------------
                /// CONTINUE BUTTON
                /// ---------------------------------------------------------------
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              InvestmentsScreen(investorId: investorId),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "View My Investments",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                /// ---------------------------------------------------------------
                /// BACK BUTTON
                /// ---------------------------------------------------------------
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Back to Dashboard",
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
