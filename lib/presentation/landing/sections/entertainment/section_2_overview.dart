import 'package:flutter/material.dart';

class EntertainmentOverviewSection extends StatelessWidget {
  const EntertainmentOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      constraints: const BoxConstraints(maxWidth: 1100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Overview",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text(
            "INVESTORS SOLUTION LLC provides structured financing for film production, entertainment ventures, "
            "studio development, and international event projects. Our team works with producers, "
            "directors, studios, and entertainment companies to structure capital solutions that "
            "support production, distribution, and global expansion.",
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
        ],
      ),
    );
  }
}
