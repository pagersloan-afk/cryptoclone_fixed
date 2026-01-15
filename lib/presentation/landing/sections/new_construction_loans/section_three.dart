import 'package:flutter/material.dart';

/// 📊 Terms Section
class NewConstructionTermsSection extends StatelessWidget {
  const NewConstructionTermsSection({super.key});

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
              color: const Color(0xFFE63946),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Terms Grid
          isMobile
              ? Column(
                  children: const [
                    TermsCard(
                      title: "Purchase Financing",
                      details:
                          "Up to 50% of purchase price without permits\nUp to 65% with permits",
                    ),
                    SizedBox(height: 20),
                    TermsCard(
                      title: "Construction Financing",
                      details:
                          "Up to 100% of construction costs\nUp to 75% Loan-to-Cost (LTC)",
                    ),
                    SizedBox(height: 20),
                    TermsCard(
                      title: "Loan Structure",
                      details:
                          "Interest-only monthly payments\nOne-year term with extensions\nNo prepayment penalty",
                    ),
                  ],
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    TermsCard(
                      title: "Purchase Financing",
                      details:
                          "Up to 50% of purchase price without permits\nUp to 65% with permits",
                    ),
                    TermsCard(
                      title: "Construction Financing",
                      details:
                          "Up to 100% of construction costs\nUp to 75% Loan-to-Cost (LTC)",
                    ),
                    TermsCard(
                      title: "Loan Structure",
                      details:
                          "Interest-only monthly payments\nOne-year term with extensions\nNo prepayment penalty",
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

/// 🔄 Process Section
class NewConstructionProcessSection extends StatelessWidget {
  const NewConstructionProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      color: const Color(0xFFF2F2F2),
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
              color: const Color(0xFFE63946),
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
                      details: "Submit contract or proof of ownership",
                    ),
                    SizedBox(height: 20),
                    ProcessCard(
                      step: "Step 2",
                      details:
                          "Provide scope of work, budget, plans, and permits",
                    ),
                    SizedBox(height: 20),
                    ProcessCard(
                      step: "Step 3",
                      details:
                          "We order ARV appraisal and close when you're ready",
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
                      details: "Submit contract or proof of ownership",
                    ),
                    ProcessCard(
                      step: "Step 2",
                      details:
                          "Provide scope of work, budget, plans, and permits",
                    ),
                    ProcessCard(
                      step: "Step 3",
                      details:
                          "We order ARV appraisal and close when you're ready",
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
