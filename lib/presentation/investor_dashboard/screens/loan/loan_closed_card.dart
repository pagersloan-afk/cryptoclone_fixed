import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LoanClosedCard extends StatelessWidget {
  final Map<String, dynamic> investor;
  final String loanId;
  final Map<String, dynamic> loan;

  const LoanClosedCard({
    super.key,
    required this.investor,
    required this.loanId,
    required this.loan,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final double totalPaid = (loan['totalPaid'] ?? 0).toDouble();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.verified, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                "Loan Closed",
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
            "Your loan has been fully repaid. You can now explore new opportunities.",
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Text(
            "Total Paid: ${currency.format(totalPaid)}",
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _card() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF101522), Color(0xFF141A2A)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.18),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
