import 'package:flutter/material.dart';

class InvestorBenefitsGridSection extends StatelessWidget {
  const InvestorBenefitsGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final benefits = [
      {
        "icon": Icons.trending_up,
        "title": "Preferred Lending Rates",
        "desc":
            "Investor Members may qualify for reduced interest rates and lower origination fees.",
      },
      {
        "icon": Icons.verified,
        "title": "Priority Loan Review",
        "desc":
            "Loan applications submitted by investors receive priority underwriting and faster decisions.",
      },
      {
        "icon": Icons.account_balance_wallet,
        "title": "Higher Borrowing Limits",
        "desc":
            "Investors may access larger loan amounts based on their relationship and investment profile.",
      },
      {
        "icon": Icons.lock_clock,
        "title": "Exclusive Loan Products",
        "desc":
            "Access specialized credit facilities, bridge loans, and portfolio‑backed financing.",
      },
      {
        "icon": Icons.group,
        "title": "Relationship‑Based Underwriting",
        "desc":
            "Your investment history strengthens your credit profile and streamlines documentation.",
      },
      {
        "icon": Icons.pie_chart,
        "title": "Dual Financial Benefit",
        "desc":
            "Earn returns on your investment while accessing capital for your own projects.",
      },
    ];

    return Container(
      color: const Color(0xFFF4F4F4),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: benefits.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isMobile ? 1 : 3,
          crossAxisSpacing: isMobile ? 12 : 20,
          mainAxisSpacing: isMobile ? 16 : 20,
          childAspectRatio: isMobile ? 2.1 : 1.95,
        ),
        itemBuilder: (context, index) {
          final item = benefits[index];

          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  item["icon"] as IconData,
                  size: isMobile ? 32 : 40,
                  color: const Color(0xFFC4001D),
                ),
                const SizedBox(height: 16),
                Text(
                  item["title"] as String,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 15 : 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item["desc"] as String,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 12 : 13,
                    color: Colors.black87,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
