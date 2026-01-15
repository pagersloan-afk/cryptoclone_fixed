import 'package:flutter/material.dart';

class DealCardsSection extends StatelessWidget {
  const DealCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: const [
        DealCard(
          title: "Westchester County, NY",
          type: "\$722,000 Fix & Flip",
          details: "Luxury rehab. 75% ARV. Closed in 6 days.",
          imageUrl: "assets/images/deals/Westchester-County-NY.webp",
        ),
        DealCard(
          title: "Fairfield County, CT",
          type: "\$716,000 Fix & Flip",
          details: "High-end rehab. 74% ARV. Closed in 6 days.",
          imageUrl: "assets/images/deals/Fairfield-County-CT.webp",
        ),
        DealCard(
          title: "Chemung County, NY",
          type: "\$726,000 DSCR Rental",
          details: "Long-term rental. 1.25 DSCR. Closed in 4 days.",
          imageUrl: "assets/images/deals/Chemung-County-NY.webp",
        ),
        DealCard(
          title: "DOW 6.6.25",
          type: "\$360,000 Bridge Loan",
          details:
              "Short-term bridge financing. Strategic location. Closed in 5 days.",
          imageUrl: "assets/images/deals/REF-DOW-6.6.25.webp",
        ),
        DealCard(
          title: "DOW 5.30.25",
          type: "\$357,000 Bridge Loan",
          details: "Short-term bridge loan. Fast close. Flexible terms.",
          imageUrl: "assets/images/deals/REF-DOW-5.30.25.webp",
        ),
      ],
    );
  }
}

class DealCard extends StatelessWidget {
  final String title;
  final String type;
  final String details;
  final String imageUrl;

  const DealCard({
    super.key,
    required this.title,
    required this.type,
    required this.details,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.network(imageUrl, fit: BoxFit.cover),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            type,
            style: const TextStyle(fontSize: 14, color: Color(0xFFB31B1B)),
          ),
          const SizedBox(height: 8),
          Text(
            details,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              // TODO: hook up popup or navigation
            },
            child: const Text(
              "View More >",
              style: TextStyle(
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
