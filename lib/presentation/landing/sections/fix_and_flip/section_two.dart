import 'package:flutter/material.dart';

/// 🧭 Your Flip, Step-by-Step
class FlipStepSection extends StatelessWidget {
  const FlipStepSection({super.key});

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
            "Your Flip, Step-by-Step",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFC20000),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Step Cards Grid
          isMobile
              ? Column(
                  children: const [
                    FlipStepCard(
                      step: "Step 1",
                      headline: "Submit Your Deal",
                      linkText: "Upload contract or ownership proof >",
                    ),
                    SizedBox(height: 20),
                    FlipStepCard(
                      step: "Step 2",
                      headline: "Scope & Budget",
                      linkText: "Send your renovation plan >",
                    ),
                    SizedBox(height: 20),
                    FlipStepCard(
                      step: "Step 3",
                      headline: "Appraisal & Underwriting",
                      linkText: "ARV appraisal + 48hr underwriting >",
                    ),
                  ],
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    FlipStepCard(
                      step: "Step 1",
                      headline: "Submit Your Deal",
                      linkText: "Upload contract or ownership proof >",
                    ),
                    FlipStepCard(
                      step: "Step 2",
                      headline: "Scope & Budget",
                      linkText: "Send your renovation plan >",
                    ),
                    FlipStepCard(
                      step: "Step 3",
                      headline: "Appraisal & Underwriting",
                      linkText: "ARV appraisal + 48hr underwriting >",
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class FlipStepCard extends StatelessWidget {
  final String step;
  final String headline;
  final String linkText;

  const FlipStepCard({
    super.key,
    required this.step,
    required this.headline,
    required this.linkText,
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

/// 💰 Promo Section
class FixFlipPromoSection extends StatelessWidget {
  const FixFlipPromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      color: const Color(0xFFF5F5F5),
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 32 : 48,
        horizontal: isMobile ? 16 : 24,
      ),
      child: Center(
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/fix-flip-promo.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "We Fund Your Full Rehab Budget",
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Up to 100% renovation financing. No interest on unused funds.",
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 14,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFC20000)),
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 24,
                        vertical: isMobile ? 10 : 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/apply');
                    },
                    child: Text(
                      "Get the details",
                      style: TextStyle(
                        color: const Color(0xFFC20000),
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 12 : 14,
                      ),
                    ),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/fix-flip-promo.png',
                      width: 400,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "We Fund Your Full Rehab Budget",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Up to 100% renovation financing. No interest on unused funds.",
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 20),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFC20000)),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, '/apply');
                          },
                          child: const Text(
                            "Get the details",
                            style: TextStyle(
                              color: Color(0xFFC20000),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
