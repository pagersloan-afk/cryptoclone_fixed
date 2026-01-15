import 'package:flutter/material.dart';

/// 📊 Terms Section
class TermsSection extends StatelessWidget {
  const TermsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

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
            "Terms",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFC20000),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Terms Grid
          isMobile
              ? Column(
                  children: const [
                    TermsCard(
                      title: "Loan Structure",
                      details:
                          "Up to 80% LTV Purchase / Rate & Term\nUp to 75% LTV Cash-Out",
                    ),
                    SizedBox(height: 20),
                    TermsCard(
                      title: "Loan Types",
                      details:
                          "5, 7, 10, 30-year fixed\nInterest-only options available",
                    ),
                    SizedBox(height: 20),
                    TermsCard(
                      title: "Property Types",
                      details:
                          "1–4 Family, Condos, Townhomes, PUDs\nMixed-use & Multifamily (5+ units)",
                    ),
                  ],
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    TermsCard(
                      title: "Loan Structure",
                      details:
                          "Up to 80% LTV Purchase / Rate & Term\nUp to 75% LTV Cash-Out",
                    ),
                    TermsCard(
                      title: "Loan Types",
                      details:
                          "5, 7, 10, 30-year fixed\nInterest-only options available",
                    ),
                    TermsCard(
                      title: "Property Types",
                      details:
                          "1–4 Family, Condos, Townhomes, PUDs\nMixed-use & Multifamily (5+ units)",
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class TermsCard extends StatelessWidget {
  final String title;
  final String details;

  const TermsCard({super.key, required this.title, required this.details});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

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
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            details,
            style: TextStyle(
              fontSize: isMobile ? 12 : 13,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
