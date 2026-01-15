import 'package:flutter/material.dart';

class RentalStrategySection extends StatelessWidget {
  const RentalStrategySection({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 900;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 32 : 48,
        horizontal: isMobile ? 16 : 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Your Rental Strategy, Step-by-Step",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFC20000),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Strategy Steps Grid
          isMobile
              ? Column(
                  children: const [
                    StrategyCard(
                      step: "Step 1",
                      headline: "Submit Your Property",
                      linkText: "Upload address and rent roll >",
                    ),
                    SizedBox(height: 20),
                    StrategyCard(
                      step: "Step 2",
                      headline: "DSCR Calculation",
                      linkText: "We analyze cash flow vs debt >",
                    ),
                    SizedBox(height: 20),
                    StrategyCard(
                      step: "Step 3",
                      headline: "Appraisal & Closing",
                      linkText: "Fast appraisal + 48hr underwriting >",
                    ),
                  ],
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    StrategyCard(
                      step: "Step 1",
                      headline: "Submit Your Property",
                      linkText: "Upload address and rent roll >",
                    ),
                    StrategyCard(
                      step: "Step 2",
                      headline: "DSCR Calculation",
                      linkText: "We analyze cash flow vs debt >",
                    ),
                    StrategyCard(
                      step: "Step 3",
                      headline: "Appraisal & Closing",
                      linkText: "Fast appraisal + 48hr underwriting >",
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class StrategyCard extends StatelessWidget {
  final String step;
  final String headline;
  final String linkText;

  const StrategyCard({
    super.key,
    required this.step,
    required this.headline,
    required this.linkText,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 900;

    return Container(
      width: isMobile ? double.infinity : 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // prevents overflow errors
        children: [
          Text(
            step,
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            headline,
            style: TextStyle(
              fontSize: isMobile ? 12 : 14,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/apply');
            },
            child: Text(
              linkText,
              style: TextStyle(
                color: const Color(0xFFC20000),
                fontWeight: FontWeight.bold,
                fontSize: isMobile ? 12 : 14,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
