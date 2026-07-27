import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../loan_request/loan_request_screen.dart';
import 'loan_eligibility_details/loan_eligibility_details_screen.dart';

class LoanEligibilityCard extends StatefulWidget {
  final Map<String, dynamic> investor;

  const LoanEligibilityCard({super.key, required this.investor});

  @override
  State<LoanEligibilityCard> createState() => _LoanEligibilityCardState();
}

class _LoanEligibilityCardState extends State<LoanEligibilityCard> {
  double? approvedAmount; // ⭐ Admin-approved loan amount
  bool hasActiveLoan = false;

  @override
  void initState() {
    super.initState();
    _fetchActiveLoan();
  }

  Future<void> _fetchActiveLoan() async {
    final investorId = widget.investor["investorId"];

    final query = await FirebaseFirestore.instance
        .collection("Loans")
        .where("investorId", isEqualTo: investorId)
        .where("status", isEqualTo: "active")
        .limit(1)
        .get();

    if (query.docs.isNotEmpty) {
      final loan = query.docs.first.data();
      setState(() {
        hasActiveLoan = true;
        approvedAmount = double.tryParse("${loan["approvedAmount"]}") ?? 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    // ⭐ DEMO system values
    final double demoEligibleAmount =
        double.tryParse("${widget.investor["maxLoanEligible"]}") ?? 0.0;

    final double demoScore =
        double.tryParse("${widget.investor["eligibilityScore"]}") ?? 0.0;

    // ⭐ Admin override values
    final bool adminOverride = widget.investor["adminOverride"] == true;

    final double overrideEligibleAmount =
        double.tryParse("${widget.investor["overrideMaxLoanEligible"]}") ??
        demoEligibleAmount;

    final double overrideScore =
        double.tryParse("${widget.investor["overrideEligibilityScore"]}") ??
        demoScore;

    // ⭐ Final values based on priority
    final double displayAmount = hasActiveLoan
        ? approvedAmount!
        : adminOverride
        ? overrideEligibleAmount
        : demoEligibleAmount;

    final double displayScore = hasActiveLoan
        ? overrideScore // score stays same even after approval
        : adminOverride
        ? overrideScore
        : demoScore;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _luxuryCard(),
      child: Column(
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

          SizedBox(
            height: 120,
            child: CustomPaint(
              painter: _SemiCircleGaugePainter(displayScore),
              child: Center(
                child: Text(
                  "${displayScore.toStringAsFixed(0)}%",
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
            "Eligible Amount: ${currency.format(displayAmount)}",
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoanEligibilityDetailsScreen(
                          investor: widget.investor,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "View Details",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoanRequestScreen(
                          investorId: widget.investor["investorId"],
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Apply",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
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

    final startAngle = 3.14159;
    final sweepBackground = 3.14159;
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
