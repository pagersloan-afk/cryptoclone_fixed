import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_loan_details.dart';
import '../admin_shell.dart';

class AdminLoansList extends StatelessWidget {
  const AdminLoansList({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Loans')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final loans = snapshot.data!.docs;

          return ListView.builder(
            itemCount: loans.length,
            itemBuilder: (_, index) {
              final loan = loans[index];
              final data = loan.data() as Map<String, dynamic>;

              final status = data['status'] ?? 'unknown';
              final negotiationStatus = data['negotiationStatus'] ?? 'none';

              return Card(
                color: const Color(0xFF1A1A1A),
                child: ListTile(
                  title: Text(
                    'Loan: ${loan.id}',
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    _subtitleText(data),
                    style: TextStyle(
                      color: status == 'cancelled'
                          ? Colors.redAccent
                          : Colors.white70,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.arrow_forward, color: Colors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdminLoanDetails(loanId: loan.id),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _subtitleText(Map<String, dynamic> data) {
    final status = data['status'] ?? 'unknown';
    final negotiationStatus = data['negotiationStatus'] ?? 'none';
    final requestedAmount = data['requestedAmount'];

    // CANCELLED
    if (status == 'cancelled') {
      return 'Status: cancelled';
    }

    // PENDING — waiting for admin approval
    if (status == 'pending') {
      return 'Status: pending | Requested: \$$requestedAmount';
    }

    // APPROVED — waiting for investor decision
    if (status == 'approved' && negotiationStatus == 'none') {
      return 'Approved — awaiting investor decision';
    }

    // NEGOTIATION — investor requested modification
    if (negotiationStatus == 'pending') {
      return 'Modification requested — review required';
    }

    // NEGOTIATION — admin sent counter-offer
    if (negotiationStatus == 'counter') {
      return 'Counter-offer sent — awaiting investor response';
    }

    // NEGOTIATION — investor accepted counter-offer
    if (negotiationStatus == 'accepted') {
      return 'Investor accepted — ready for funding';
    }

    // NEGOTIATION — rejected
    if (negotiationStatus == 'rejected') {
      return 'Negotiation rejected — loan cancelled';
    }

    // ACTIVE LOAN (not started)
    if (status == 'active' && (data['totalPaid'] ?? 0) <= 0) {
      return 'Active — not started | Approved: \$${data['approvedAmount']}';
    }

    // STARTED LOAN (payments ongoing)
    if (status == 'active' && (data['totalPaid'] ?? 0) > 0) {
      return 'Loan in progress | Paid: \$${data['totalPaid']}';
    }

    // CLOSED LOAN
    if (status == 'closed') {
      return 'Loan closed';
    }

    // FALLBACK
    return 'Status: $status | Requested: \$$requestedAmount';
  }
}
