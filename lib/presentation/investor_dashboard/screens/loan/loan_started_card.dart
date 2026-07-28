import 'package:ecommerce_app/presentation/investor_dashboard/screens/loan/loan_eligibility_details/loan_eligibility_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LoanStartedCard extends StatelessWidget {
  final Map<String, dynamic> investor;
  final String loanId;
  final Map<String, dynamic> loan;

  const LoanStartedCard({
    super.key,
    required this.investor,
    required this.loanId,
    required this.loan,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final double approvedAmount = (loan['approvedAmount'] ?? 0).toDouble();
    final double monthlyPayment = (loan['monthlyPayment'] ?? 0).toDouble();
    final double totalInterest = (loan['totalInterest'] ?? 0).toDouble();
    final double totalPaid = (loan['totalPaid'] ?? 0).toDouble();
    final double remainingBalance = (loan['remainingBalance'] ?? 0).toDouble();

    final int termMonths =
        (loan['approvedTermMonths'] ?? loan['termMonths'] ?? 0).toInt();
    final double apy = (loan['approvedApy'] ?? loan['apy'] ?? 0).toDouble();
    final String repaymentType =
        (loan['approvedRepaymentType'] ?? loan['requestedRepaymentType'] ?? '');

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.payments, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                "Loan In Progress",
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
            "Your loan has started. You can no longer cancel, but you can manage repayments.",
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          Text(
            "Approved Amount: ${currency.format(approvedAmount)}",
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            "Term: $termMonths months",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          Text(
            "APY: ${apy.toStringAsFixed(2)}%",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Text(
            "Repayment Type: $repaymentType",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Text(
            "Monthly Payment: ${currency.format(monthlyPayment)}",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          Text(
            "Total Interest: ${currency.format(totalInterest)}",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          Text(
            "Total Paid: ${currency.format(totalPaid)}",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          Text(
            "Remaining Balance: ${currency.format(remainingBalance)}",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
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
