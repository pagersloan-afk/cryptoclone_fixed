import 'package:flutter/material.dart';

/// 🧠 Personal Loan Tools Section
class PersonalLoanToolsSection extends StatelessWidget {
  const PersonalLoanToolsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF2F2F2), // card-background-gray
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Personal Loan Tools",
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
                imageAsset: "assets/images/tool-loan-calc.jpg",
                title: "Loan Calculator",
                linkText: "Estimate your payments >",
                route: "/tools/personal-loan-calculator",
              ),
              ToolCard(
                imageAsset: "assets/images/tool-compare.jpg",
                title: "Compare Loan Types",
                linkText: "Personal vs Credit Card >",
                route: "/tools/compare-loans",
              ),
              ToolCard(
                imageAsset: "assets/images/tool-eligibility.jpg",
                title: "Check Eligibility",
                linkText: "See if you qualify >",
                route: "/tools/eligibility-check",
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

/// ❓ Personal Loans FAQ Section
class PersonalLoansFaqSection extends StatelessWidget {
  const PersonalLoansFaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // card-background-white
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Personal Loans FAQs",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB31B1B), // ps-mid-page-title
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // FAQ Items
          const FaqItem(
            question: "How much can I borrow?",
            answer:
                "Loan amounts range from \$3,000 to \$100,000 depending on your credit and income.",
          ),
          const FaqItem(
            question: "Is there a prepayment penalty?",
            answer:
                "No. You can pay off your loan early without any fees or penalties.",
          ),
          const FaqItem(
            question: "How fast can I get the funds?",
            answer:
                "Funds are typically deposited within 1–2 business days after approval.",
          ),
        ],
      ),
    );
  }
}

class FaqItem extends StatelessWidget {
  final String question;
  final String answer;

  const FaqItem({super.key, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 8),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      title: Text(
        question,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      trailing: const Icon(Icons.expand_more, color: Colors.black54),
      children: [
        Text(
          answer,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }
}
