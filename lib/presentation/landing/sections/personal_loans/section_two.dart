import 'package:flutter/material.dart';

/// 🧭 Quick Start CTA Section
class PersonalLoansQuickStartCtaSection extends StatelessWidget {
  const PersonalLoansQuickStartCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // card-background-white
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Get Started with a Personalized Offer",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB31B1B), // ps-mid-page-title
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Text(
            "Check your rate in minutes. No impact to your credit score.",
            style: TextStyle(fontSize: 14, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          // CTA Buttons
          Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB31B1B),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/apply-personal');
                },
                child: const Text(
                  "Check My Rate",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB31B1B),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/learn/personal-loans');
                },
                child: const Text(
                  "Learn More",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 💳 Personal Loan Promo Cards Section
class PersonalLoanPromoSection extends StatelessWidget {
  const PersonalLoanPromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF9F9F9), // promo-card-section background
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Why Choose a Personal Loan?",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Promo Cards Grid
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              PromoCard(
                imageAsset: "assets/icons/fixed-rate.png",
                title: "Fixed Monthly Payments",
                description:
                    "Predictable payments with no surprises. No variable rates or hidden fees.",
                linkText: "See how it works >",
                route: "/learn/fixed-rate",
              ),
              PromoCard(
                imageAsset: "assets/icons/no-collateral.png",
                title: "No Collateral Needed",
                description:
                    "Get approved based on your credit — no home or car required.",
                linkText: "Learn more >",
                route: "/learn/no-collateral",
              ),
              PromoCard(
                imageAsset: "assets/icons/funding-speed.png",
                title: "Fast Funding",
                description:
                    "Receive funds in as little as 1 business day after approval.",
                linkText: "See timeline >",
                route: "/learn/funding-speed",
              ),
              PromoCard(
                imageAsset: "assets/icons/debt-consolidation.png",
                title: "Debt Consolidation",
                description:
                    "Combine multiple payments into one — and potentially lower your interest rate.",
                linkText: "Explore options >",
                route: "/learn/debt-consolidation",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PromoCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String description;
  final String linkText;
  final String route;

  const PromoCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.description,
    required this.linkText,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Image.asset(imageAsset, height: 64),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, route);
            },
            child: Text(
              linkText,
              style: const TextStyle(
                color: Color(0xFFB31B1B),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
