import 'package:flutter/material.dart';

/// 🔵 Personal Loans Hero Banner
class PersonalLoansHeroBanner extends StatelessWidget {
  const PersonalLoansHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height, // 100vh
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image (personal-loans-canvas)
          Image.asset(
            'assets/images/personal-loans-hero.jpg', // ✅ save locally
            fit: BoxFit.cover,
          ),

          // Overlay content
          Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.4), // hero-overlay
                borderRadius: BorderRadius.circular(8),
              ),
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Flexible Personal Loans. Fast Decisions.",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "No collateral required. Fixed rates. Funds in as little as 1 business day.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFFB31B1B,
                      ), // ps-btn-primary
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/apply');
                    },
                    child: const Text(
                      "Apply Now",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
