import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/features/statement/statement_pdf_screen.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/expandable_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RepaymentSimulationSection extends StatelessWidget {
  final String investorId;
  final NumberFormat currency;

  const RepaymentSimulationSection({
    super.key,
    required this.investorId,
    required this.currency,
  });

  DateTime _toDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value;
    if (value is Timestamp) return value.toDate();
    return DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('Loans')
          .where('investorId', isEqualTo: investorId)
          .where('status', isEqualTo: 'active')
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final loans = snapshot.data!.docs;

        if (loans.isNotEmpty) {
          final loanDoc = loans.first;
          final loanId = loanDoc.id;
          final loan = loanDoc.data() as Map<String, dynamic>;

          return _activeRepayment(context, loan, loanId);
        }

        return _eligibilitySimulation();
      },
    );
  }

  Widget _activeRepayment(
    BuildContext context,
    Map<String, dynamic> loan,
    String loanId,
  ) {
    final double monthlyPayment = (loan['monthlyPayment'] ?? 0).toDouble();
    final double totalInterest = (loan['totalInterest'] ?? 0).toDouble();
    final double totalPaid = (loan['totalPaid'] ?? 0).toDouble();
    final double remainingBalance = (loan['remainingBalance'] ?? 0).toDouble();
    final double approvedAmount = (loan['approvedAmount'] ?? 0).toDouble();

    final int termMonths =
        (loan['approvedTermMonths'] ?? loan['termMonths'] ?? 0).toInt();

    final double principalPaid = (approvedAmount - remainingBalance).clamp(
      0,
      approvedAmount,
    );

    final double progress = approvedAmount > 0
        ? (principalPaid / approvedAmount)
        : 0.0;

    final int monthsPaid = monthlyPayment > 0
        ? (totalPaid / monthlyPayment).floor().clamp(0, termMonths)
        : 0;

    final DateTime baseDate = _toDate(loan['updatedAt'] ?? loan['createdAt']);
    final DateTime nextPaymentDate = DateTime(
      baseDate.year,
      baseDate.month + 1,
      baseDate.day,
    );
    final String nextPaymentFormatted = DateFormat.yMMMEd().format(
      nextPaymentDate,
    );

    return ExpandableCard(
      title: "Active Loan Repayment",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Monthly Payment: ${currency.format(monthlyPayment)}",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Total Interest: ${currency.format(totalInterest)}",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Total Paid: ${currency.format(totalPaid)}",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Remaining Balance: ${currency.format(remainingBalance)}",
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 20),

          const Text(
            "Repayment Progress",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(
                Colors.tealAccent,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "${(progress * 100).toStringAsFixed(1)}% repaid",
            style: const TextStyle(color: Colors.white60, fontSize: 11),
          ),

          const SizedBox(height: 20),

          Text(
            "Next Payment Due: $nextPaymentFormatted",
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          Text(
            "Months Paid: $monthsPaid / $termMonths",
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),

          const SizedBox(height: 20),

          const Text(
            "Amortization Breakdown (Preview)",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 10),

          _amortizationPreview(
            context,
            monthlyPayment: monthlyPayment,
            remainingBalance: remainingBalance,
            principalPaid: principalPaid,
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StatementPdfScreen(
                    investorId: investorId,
                    loanId: loanId,
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.tealAccent,
              foregroundColor: Colors.black,
            ),
            child: const Text(
              "View Statement PDF",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _amortizationPreview(
    BuildContext context, {
    required double monthlyPayment,
    required double remainingBalance,
    required double principalPaid,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Principal Paid: ${currency.format(principalPaid)}",
          style: const TextStyle(color: Colors.white70),
        ),
        Text(
          "Interest Portion (est.): ${currency.format(monthlyPayment * 0.35)}",
          style: const TextStyle(color: Colors.white70),
        ),
        Text(
          "Principal Portion (est.): ${currency.format(monthlyPayment * 0.65)}",
          style: const TextStyle(color: Colors.white70),
        ),
        Text(
          "Remaining Balance: ${currency.format(remainingBalance)}",
          style: const TextStyle(color: Colors.white70),
        ),
      ],
    );
  }

  Widget _eligibilitySimulation() {
    return ExpandableCard(
      title: "Repayment Simulation",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "No active loan — showing eligibility simulation",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
