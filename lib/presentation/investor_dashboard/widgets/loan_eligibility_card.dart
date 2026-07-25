import 'package:ecommerce_app/presentation/investor_dashboard/screens/loan_eligibility_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LoanEligibilityCard extends StatelessWidget {
  final Map<String, dynamic> investor;

  const LoanEligibilityCard({super.key, required this.investor});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final double eligibleAmount =
        double.tryParse("${investor["maxLoanEligible"]}") ?? 0.0;

    final double eligibilityScore =
        double.tryParse("${investor["eligibilityScore"]}") ?? 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _luxuryCard(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.credit_score, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                "Loan Eligibility",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          const Text(
            "You are eligible for higher investment tiers",
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),

          const SizedBox(height: 20),

          // ⭐ REAL SEMI‑CIRCLE GAUGE (GiftPay style)
          SizedBox(
            height: 120,
            child: CustomPaint(
              painter: _SemiCircleGaugePainter(eligibilityScore),
              child: Center(
                child: Text(
                  "${eligibilityScore.toStringAsFixed(0)}%",
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.tealAccent,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            "Eligible Amount: ${currency.format(eligibleAmount)}",
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      LoanEligibilityDetailsScreen(investor: investor),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.tealAccent,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              "View Eligibility Details",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _luxuryCard() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.22),
          blurRadius: 32,
          spreadRadius: 1,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }
}

class _SemiCircleGaugePainter extends CustomPainter {
  final double score;

  _SemiCircleGaugePainter(this.score);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final startAngle = 3.14159; // 180 degrees
    final sweepBackground = 3.14159; // full semi-circle
    final sweepForeground = 3.14159 * (score.clamp(0, 100) / 100);

    final backgroundPaint = Paint()
      ..color = Colors.white12
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final foregroundPaint = Paint()
      ..color = Colors.tealAccent
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepBackground, false, backgroundPaint);
    canvas.drawArc(rect, startAngle, sweepForeground, false, foregroundPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
