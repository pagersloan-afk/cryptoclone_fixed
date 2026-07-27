import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/loan/loan_eligibility_details/loan_eligibility_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ActiveLoanCard extends StatefulWidget {
  final Map<String, dynamic> investor;
  final String loanId;
  final Map<String, dynamic> loan;

  const ActiveLoanCard({
    super.key,
    required this.investor,
    required this.loanId,
    required this.loan,
  });

  @override
  State<ActiveLoanCard> createState() => _ActiveLoanCardState();
}

class _ActiveLoanCardState extends State<ActiveLoanCard> {
  bool cancelling = false;

  Future<void> _cancelLoan() async {
    setState(() => cancelling = true);
    try {
      await FirebaseFirestore.instance
          .collection('Loans')
          .doc(widget.loanId)
          .update({
            'status': 'cancelled',
            'updatedAt': FieldValue.serverTimestamp(),
          });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Loan cancelled before funding'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to cancel loan: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => cancelling = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final double approvedAmount = (widget.loan['approvedAmount'] ?? 0)
        .toDouble();
    final double monthlyPayment = (widget.loan['monthlyPayment'] ?? 0)
        .toDouble();
    final double totalInterest = (widget.loan['totalInterest'] ?? 0).toDouble();
    final double remainingBalance =
        (widget.loan['remainingBalance'] ?? approvedAmount).toDouble();
    final int termMonths = (widget.loan['termMonths'] ?? 0).toInt();
    final double apy = (widget.loan['apy'] ?? 0).toDouble();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                "Loan Approved",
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
            "Your loan is approved and ready to start.",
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
            "Monthly Payment: ${currency.format(monthlyPayment)}",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          Text(
            "Total Interest: ${currency.format(totalInterest)}",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          Text(
            "Remaining Balance: ${currency.format(remainingBalance)}",
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 20),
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
                  onPressed: cancelling ? null : _cancelLoan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: cancelling
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "Cancel Loan",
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
