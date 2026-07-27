import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/loan/loan_approved_card.dart';
import 'package:flutter/material.dart';

import 'loan_eligibility_card.dart';
import 'loan_requested_card.dart';
import 'active_loan_card.dart';
import 'loan_started_card.dart';
import 'loan_closed_card.dart';

class LoanStatusController extends StatelessWidget {
  final Map<String, dynamic> investor;

  const LoanStatusController({super.key, required this.investor});

  @override
  Widget build(BuildContext context) {
    final investorId = investor['investorId'];

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('Loans')
              .where('investorId', isEqualTo: investorId)
              .orderBy('createdAt', descending: true)
              .limit(1)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 160,
                child: Center(
                  child: CircularProgressIndicator(color: Colors.tealAccent),
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return LoanEligibilityCard(investor: investor);
            }

            final doc = snapshot.data!.docs.first;
            final loan = doc.data() as Map<String, dynamic>;
            final status = (loan['status'] ?? '').toString().toLowerCase();
            final double totalPaid = (loan['totalPaid'] ?? 0).toDouble();

            // NEW STATE: Approved but not funded
            if (status == 'approved') {
              return LoanApprovedCard(
                investor: investor,
                loanId: doc.id,
                loan: loan,
              );
            }

            if (status == 'requested') {
              return LoanRequestedCard(
                investor: investor,
                loanId: doc.id,
                loan: loan,
              );
            }

            if (status == 'active') {
              if (totalPaid <= 0) {
                return ActiveLoanCard(
                  investor: investor,
                  loanId: doc.id,
                  loan: loan,
                );
              } else {
                return LoanStartedCard(
                  investor: investor,
                  loanId: doc.id,
                  loan: loan,
                );
              }
            }

            if (status == 'closed') {
              return LoanClosedCard(
                investor: investor,
                loanId: doc.id,
                loan: loan,
              );
            }

            return LoanEligibilityCard(investor: investor);
          },
        ),
      ),
    );
  }
}
