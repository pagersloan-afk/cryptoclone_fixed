import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../admin_shell.dart';
import 'admin_loan_approval.dart';
import 'admin_loan_negotiation_review.dart'; // ⭐ NEW IMPORT

class AdminLoanDetails extends StatelessWidget {
  final String loanId;

  const AdminLoanDetails({super.key, required this.loanId});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      child: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Loans')
            .doc(loanId)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>?;

          if (data == null) {
            return const Center(
              child: Text(
                'Loan not found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final status = data['status'] ?? 'unknown';
          final negotiationStatus = data['negotiationStatus'] ?? 'none';

          return ListView(
            children: [
              const Text(
                'Loan Details',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
              const SizedBox(height: 20),

              _Row(
                label: 'Requested Amount',
                value: '\$${data['requestedAmount']}',
              ),
              _Row(label: 'Status', value: status),
              _Row(label: 'Investor ID', value: data['investorId']),
              _Row(
                label: 'Requested Term',
                value: '${data['requestedTermMonths']} months',
              ),
              _Row(
                label: 'Repayment Type',
                value: data['requestedRepaymentType'],
              ),

              const SizedBox(height: 20),

              // ⭐ STATUS: pending → admin can approve loan
              if (status == 'pending')
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AdminLoanApproval(loanId: loanId),
                      ),
                    );
                  },
                  child: const Text('Approve Loan'),
                ),

              // ⭐ STATUS: approved → investor must accept or negotiate
              if (status == 'approved' && negotiationStatus == 'none')
                const Text(
                  "Loan approved — awaiting investor decision.",
                  style: TextStyle(color: Colors.tealAccent, fontSize: 16),
                ),

              // ⭐ NEGOTIATION: investor requested modification
              if (negotiationStatus == 'pending')
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            AdminLoanNegotiationReview(loanId: loanId),
                      ),
                    );
                  },
                  child: const Text("Review Modification Request"),
                ),

              // ⭐ NEGOTIATION: admin sent counter-offer
              if (negotiationStatus == 'counter')
                const Text(
                  "Counter-offer sent — awaiting investor response.",
                  style: TextStyle(color: Colors.orangeAccent, fontSize: 16),
                ),

              // ⭐ NEGOTIATION: investor accepted counter-offer
              if (negotiationStatus == 'accepted')
                const Text(
                  "Investor accepted the terms — ready for funding.",
                  style: TextStyle(color: Colors.greenAccent, fontSize: 16),
                ),

              // ⭐ NEGOTIATION: rejected
              if (negotiationStatus == 'rejected')
                const Text(
                  "Negotiation rejected — loan cancelled.",
                  style: TextStyle(color: Colors.redAccent, fontSize: 16),
                ),

              // ⭐ STATUS: cancelled
              if (status == 'cancelled')
                const Text(
                  "This loan has been cancelled.",
                  style: TextStyle(color: Colors.redAccent, fontSize: 16),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;

  const _Row({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70)),
      trailing: Text(value, style: const TextStyle(color: Colors.white)),
    );
  }
}
