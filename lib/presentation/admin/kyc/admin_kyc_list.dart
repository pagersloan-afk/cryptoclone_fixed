import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_kyc_review.dart';
import '../admin_shell.dart';

class AdminKycList extends StatelessWidget {
  const AdminKycList({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Investors')
            .where('kyc.status', isNotEqualTo: 'not_verified')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final investors = snapshot.data!.docs;

          if (investors.isEmpty) {
            return const Center(
              child: Text(
                'No KYC submissions yet',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return ListView.builder(
            itemCount: investors.length,
            itemBuilder: (_, index) {
              final doc = investors[index];
              final data = doc.data() as Map<String, dynamic>;
              final status = data['kyc']?['status'] ?? 'unknown';

              return Card(
                color: const Color(0xFF1A1A1A),
                child: ListTile(
                  title: Text(
                    data['fullName'] ?? 'Investor ${doc.id}',
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    'KYC Status: $status',
                    style: TextStyle(
                      color: status == 'verified'
                          ? Colors.greenAccent
                          : status == 'pending'
                          ? Colors.orangeAccent
                          : Colors.redAccent,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.arrow_forward, color: Colors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdminKycReview(investorId: doc.id),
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
}
