import 'package:flutter/material.dart';

/// 🏡 Homebuying Promo Cards
class HomebuyingPromoSection extends StatelessWidget {
  const HomebuyingPromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF9F9F9), // promo-card-section background
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Homebuying starts here",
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
                imageAsset: "assets/icons/afford.png",
                title: "See what you can afford",
                description:
                    "Get a customized mortgage estimate — no credit impact.",
                linkText: "Check price range >",
                route: "/tools/affordability",
              ),
              PromoCard(
                imageAsset: "assets/icons/search.png",
                title: "Shop for homes",
                description:
                    "Access exclusive real estate tools for INVESTORS SOLUTION LLC’s customers.",
                linkText: "Start home shopping >",
                route: "/tools/home-search",
              ),
              PromoCard(
                imageAsset: "assets/icons/compass.png",
                title: "First-time buyer tips",
                description: "Learn the key steps and get guided support.",
                linkText: "Begin your journey >",
                route: "/learn/first-home",
              ),
              PromoCard(
                imageAsset: "assets/icons/checkmark.png",
                title: "Ready to apply?",
                description:
                    "Submit your mortgage application and take the final steps to homeownership.",
                linkText: "Apply now >",
                route: "/mortgage/apply",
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

/// 🧠 Mortgage Tools Section
class MortgageToolsSection extends StatelessWidget {
  const MortgageToolsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF2F2F2), // card-background-gray
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Mortgage Tools",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB31B1B), // ps-mid-page-title
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Tools Grid
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              ToolCard(
                imageAsset: "assets/images/tool-arv.webp",
                title: "Mortgage Calculators",
                linkText: "Run the numbers >",
                route: "/mortgage/calculators",
              ),
              ToolCard(
                imageAsset: "assets/images/tool-budget.webp",
                title: "Today’s Rates",
                linkText: "Check current APRs >",
                route: "/mortgage/rates",
              ),
              ToolCard(
                imageAsset: "assets/images/tool-compare.png",
                title: "Learning Center",
                linkText: "Explore articles >",
                route: "/mortgage/learn",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ToolCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String linkText;
  final String route;

  const ToolCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.linkText,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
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
          Image.asset(imageAsset, height: 100),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
