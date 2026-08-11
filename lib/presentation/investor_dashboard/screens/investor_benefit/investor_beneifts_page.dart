import 'package:flutter/material.dart';
import 'package:ecommerce_app/common/app_scaffold.dart';

class InvestorBenefitsMemberPage extends StatelessWidget {
  const InvestorBenefitsMemberPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return AppScaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF050A1A),
        elevation: 0,
        title: const Text(
          "Investor Benefits",
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16 : 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO
            Text(
              "Exclusive Membership Benefits",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: isMobile ? 22 : 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "As an Investor Member, you gain access to preferred lending rates, priority underwriting, higher borrowing limits, and exclusive credit facilities.",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: isMobile ? 13 : 15,
                color: Colors.white70,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 32),

            // GRID OF BENEFITS
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _benefits.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 1 : 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: isMobile ? 2.00 : 2.40,
              ),
              itemBuilder: (context, index) {
                final item = _benefits[index];
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1229),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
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
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item["desc"] as String,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: isMobile ? 12 : 13,
                          color: Colors.white70,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            // DETAILED SECTIONS
            Text(
              "Detailed Membership Privileges",
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: isMobile ? 20 : 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            ..._details.map(
              (d) => Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: _detailCard(d["title"]!, d["desc"]!),
              ),
            ),

            const SizedBox(height: 40),

            // CTA
            Center(
              child: SizedBox(
                width: isMobile ? double.infinity : 300,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/investor-loans');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC4001D),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16),
                  ),
                  child: const Text(
                    "Explore Loan Options",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  // BENEFITS LIST
  static final List<Map<String, dynamic>> _benefits = [
    {
      "icon": Icons.trending_up,
      "title": "Preferred Lending Rates",
      "desc": "Reduced interest rates and lower origination fees.",
    },
    {
      "icon": Icons.verified,
      "title": "Priority Loan Review",
      "desc": "Investor applications receive priority underwriting.",
    },
    {
      "icon": Icons.account_balance_wallet,
      "title": "Higher Borrowing Limits",
      "desc": "Access larger loan amounts based on your investment profile.",
    },
    {
      "icon": Icons.lock_clock,
      "title": "Exclusive Loan Products",
      "desc":
          "Bridge loans, portfolio‑backed credit, and institutional financing.",
    },
    {
      "icon": Icons.group,
      "title": "Relationship‑Based Underwriting",
      "desc": "Your investment history strengthens your credit profile.",
    },
    {
      "icon": Icons.pie_chart,
      "title": "Dual Financial Benefit",
      "desc": "Earn returns while accessing capital for your own projects.",
    },
  ];

  // DETAILED PRIVILEGES
  static final List<Map<String, String>> _details = [
    {
      "title": "Preferred Lending Rates",
      "desc":
          "Investor Members may qualify for reduced interest rates, discounted origination fees, and flexible repayment structures.",
    },
    {
      "title": "Priority Underwriting",
      "desc":
          "Investor loan applications receive priority review, faster processing, and streamlined documentation requirements.",
    },
    {
      "title": "Higher Borrowing Limits",
      "desc":
          "Your investment relationship may increase your maximum loan eligibility, subject to underwriting and collateral evaluation.",
    },
    {
      "title": "Exclusive Credit Facilities",
      "desc":
          "Access specialized financing options including bridge loans, portfolio‑backed credit, and institutional‑grade lending programs.",
    },
    {
      "title": "Dual Financial Benefit",
      "desc":
          "Earn returns on your investment while accessing capital for your own projects.",
    },
  ];

  // DETAIL CARD
  Widget _detailCard(String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1229),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            desc,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: Colors.white70,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
