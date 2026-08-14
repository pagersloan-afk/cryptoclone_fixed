import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LoanRequestedCard extends StatefulWidget {
  final Map<String, dynamic> investor;
  final String loanId;
  final Map<String, dynamic> loan;

  const LoanRequestedCard({
    super.key,
    required this.investor,
    required this.loanId,
    required this.loan,
  });

  @override
  State<LoanRequestedCard> createState() => _LoanRequestedCardState();
}

class _LoanRequestedCardState extends State<LoanRequestedCard> {
  bool cancelling = false;

  Future<void> _cancelRequest() async {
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
            content: Text('Loan request cancelled'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to cancel request: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => cancelling = false);
    }
  }

  /// ⭐ Helper to build repayment summary
  String repaymentSummary(Map<String, dynamic> loan) {
    final type =
        loan['approvedRepaymentType'] ??
        loan['requestedRepaymentType'] ??
        'amortized';
    final snapshot = loan['repaymentSnapshot'] ?? {};
    final monthly = snapshot['monthlyPayment'] ?? 0;
    final balloon = snapshot['balloon'] ?? 0;

    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    switch (type) {
      case 'interest_only':
        return "Interest-only: Pay ${currency.format(monthly)} monthly, principal due at maturity.";
      case 'balloon':
        return "Balloon: Pay ${currency.format(monthly)} monthly, balloon payment ${currency.format(balloon)} at end.";
      case 'fixed_principal':
        return "Fixed principal: Monthly principal + interest, approx ${currency.format(monthly)}.";
      case 'amortized':
      default:
        return "Amortized: Monthly payment ${currency.format(monthly)}.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final double requestedAmount = (widget.loan['requestedAmount'] ?? 0)
        .toDouble();
    final int termMonths = (widget.loan['requestedTermMonths'] ?? 0).toInt();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.pending_actions, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                "Loan Request Pending",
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
            "Your loan request is under review by our team.",
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          Text(
            "Requested Amount: ${currency.format(requestedAmount)}",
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
            repaymentSummary(widget.loan), // ⭐ Show repayment summary
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: cancelling ? null : _cancelRequest,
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
                      "Cancel Request",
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
