import 'package:flutter/material.dart';

/// 🔄 Process Section
class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      color: const Color(0xFFEEEEEE),
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 32 : 48,
        horizontal: isMobile ? 16 : 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Process",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFC20000),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Process Steps Grid
          isMobile
              ? Column(
                  children: const [
                    ProcessCard(
                      step: "Step 1",
                      details: "You select your loan term",
                    ),
                    SizedBox(height: 20),
                    ProcessCard(
                      step: "Step 2",
                      details: "You provide basic property info",
                    ),
                    SizedBox(height: 20),
                    ProcessCard(
                      step: "Step 3",
                      details: "We order appraisal and begin underwriting",
                    ),
                  ],
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    ProcessCard(
                      step: "Step 1",
                      details: "You select your loan term",
                    ),
                    ProcessCard(
                      step: "Step 2",
                      details: "You provide basic property info",
                    ),
                    ProcessCard(
                      step: "Step 3",
                      details: "We order appraisal and begin underwriting",
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class ProcessCard extends StatelessWidget {
  final String step;
  final String details;

  const ProcessCard({super.key, required this.step, required this.details});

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
            step,
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              fontWeight: FontWeight.bold,
            ),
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

/// 🧾 Borrower Requirements Section
class BorrowerRequirementsSection extends StatelessWidget {
  const BorrowerRequirementsSection({super.key});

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
              color: const Color(0xFFC20000),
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
                      details: "Minimum FICO score of 680",
                    ),
                    SizedBox(height: 20),
                    RequirementCard(
                      title: "Experience",
                      details:
                          "You must own at least one property (primary residence qualifies)",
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
                      details: "Minimum FICO score of 680",
                    ),
                    RequirementCard(
                      title: "Experience",
                      details:
                          "You must own at least one property (primary residence qualifies)",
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
