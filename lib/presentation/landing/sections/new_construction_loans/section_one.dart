import 'package:flutter/material.dart';

/// 🏗️ New Construction Image Card
class NewConstructionImageCard extends StatelessWidget {
  const NewConstructionImageCard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      color: Colors.white,
      width: double.infinity,
      child: Image.asset(
        'assets/images/new-construction.png',
        fit: BoxFit.cover,
        width: double.infinity,
        height: isMobile ? 240 : 400, // shrink height on mobile
      ),
    );
  }
}

/// 🏗️ New Construction Loans Text Section
class NewConstructionTextSection extends StatelessWidget {
  const NewConstructionTextSection({super.key});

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
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "New Construction Loans",
                style: TextStyle(
                  fontSize: isMobile ? 22 : 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1A1A1A),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isMobile ? 12 : 16),
              Text(
                "If you're buying a property to demolish and rebuild, or developing vacant land, "
                "this is the ideal product for you. Available for 1–4 family properties.",
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  color: const Color(0xFF333333),
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isMobile ? 20 : 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE63946),
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 20 : 24,
                    vertical: isMobile ? 10 : 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/apply');
                },
                child: Text(
                  "Get Prequalified",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 12 : 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
