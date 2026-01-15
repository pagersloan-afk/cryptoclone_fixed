import 'package:flutter/material.dart';

/// 🧾 Borrower Requirements Section
class NewConstructionBorrowerRequirementsSection extends StatelessWidget {
  const NewConstructionBorrowerRequirementsSection({super.key});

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
            "Borrower Requirements",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFE63946),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Requirements Grid
          isMobile
              ? Column(
                  children: const [
                    RequirementCard(
                      title: "Entity Ownership",
                      details:
                          "Loans must be made to an LLC or corporate entity",
                    ),
                    SizedBox(height: 20),
                    RequirementCard(
                      title: "Credit Score",
                      details:
                          "No minimum FICO required — approvals built on property, leverage, and vision",
                    ),
                    SizedBox(height: 20),
                    RequirementCard(
                      title: "Experience",
                      details:
                          "Proof of 3 new construction projects\nExceptions for extensive fix-and-flip history",
                    ),
                  ],
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    RequirementCard(
                      title: "Entity Ownership",
                      details:
                          "Loans must be made to an LLC or corporate entity",
                    ),
                    RequirementCard(
                      title: "Credit Score",
                      details:
                          "No minimum FICO required — approvals built on property, leverage, and vision",
                    ),
                    RequirementCard(
                      title: "Experience",
                      details:
                          "Proof of 3 new construction projects\nExceptions for extensive fix-and-flip history",
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class RequirementCard extends StatelessWidget {
  final String title;
  final String details;

  const RequirementCard({
    super.key,
    required this.title,
    required this.details,
  });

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

/// ❓ FAQ Section
class NewConstructionFaqSection extends StatelessWidget {
  const NewConstructionFaqSection({super.key});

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
            "New Construction Loan FAQs",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFE63946),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // FAQ Items
          const FaqItem(
            question: "Can I use this for vacant land?",
            answer:
                "Yes. This product is ideal for ground-up development on vacant land.",
          ),
          const FaqItem(
            question: "Are second-home markets eligible?",
            answer:
                "No. We do not offer ground-up construction loans in second-home markets.",
          ),
          const FaqItem(
            question: "Do I need permits before applying?",
            answer:
                "No, but having permits increases your eligible loan amount.",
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
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return ExpansionTile(
      tilePadding: EdgeInsets.symmetric(horizontal: isMobile ? 4 : 8),
      childrenPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 16,
        vertical: isMobile ? 6 : 8,
      ),
      title: Text(
        question,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: isMobile ? 14 : 16,
        ),
      ),
      trailing: const Icon(Icons.expand_more, color: Colors.black54),
      children: [
        Text(
          answer,
          style: TextStyle(fontSize: isMobile ? 12 : 14, color: Colors.black87),
        ),
      ],
    );
  }
}
