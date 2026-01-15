import 'package:flutter/material.dart';

class RecentDealsGridSection extends StatelessWidget {
  const RecentDealsGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Recent Deals",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // Grid of deal cards
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: const [
              DealCard(
                title: "Westchester County, NY",
                type: "\$722,000 Fix & Flip",
                details: "Luxury rehab. 75% ARV. Closed in 6 days.",
                imageUrl: "assets/images/deals/Westchester-County-NY.jpg",
              ),
              DealCard(
                title: "Fairfield County, CT",
                type: "\$716,000 Fix & Flip",
                details: "High-end rehab. 74% ARV. Closed in 6 days.",
                imageUrl: "assets/images/deals/Fairfield-County-CT.jpg",
              ),
              // ➕ Add more DealCard widgets here
            ],
          ),
        ],
      ),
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
            onPressed: () {},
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
