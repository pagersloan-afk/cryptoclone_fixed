import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../admin_shell.dart';

class AdminKycReview extends StatelessWidget {
  final String investorId;

  const AdminKycReview({super.key, required this.investorId});

  Future<void> _approveKyc(BuildContext context) async {
    await FirebaseFirestore.instance
        .collection('Investors')
        .doc(investorId)
        .update({
          'kyc.status': 'verified',
          'kyc.verifiedAt': DateTime.now().millisecondsSinceEpoch,
          'kyc.adminReviewer': 'Admin Gift',
        });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('KYC Approved')));

    Navigator.pop(context);
  }

  Future<void> _rejectKyc(BuildContext context) async {
    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('Reject KYC', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: reasonController,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'Reason',
            labelStyle: TextStyle(color: Colors.white70),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('Investors')
                  .doc(investorId)
                  .update({
                    'kyc.status': 'rejected',
                    'kyc.rejectionReason': reasonController.text.trim(),
                  });

              Navigator.pop(ctx);
              Navigator.pop(context);

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('KYC Rejected')));
            },
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      child: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Investors')
            .doc(investorId)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>?;

          if (data == null) {
            return const Center(
              child: Text(
                'Investor not found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final kyc = Map<String, dynamic>.from(data['kyc'] ?? {});

          return ListView(
            children: [
              const Text(
                'KYC Review',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
              const SizedBox(height: 20),

              _infoRow('Full Name', data['fullName'] ?? 'Unknown'),
              _infoRow('SSN', data['ssn'] ?? 'Not provided'),
              _infoRow('Status', kyc['status'] ?? 'unknown'),

              const SizedBox(height: 20),
              const Text(
                'Documents',
                style: TextStyle(color: Colors.tealAccent, fontSize: 18),
              ),
              const SizedBox(height: 12),

              _docLink('Government ID', kyc['governmentIdUrl']),
              _docLink('Address Proof', kyc['addressProofUrl']),
              _docLink('Selfie', kyc['selfieUrl']),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () => _approveKyc(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                  foregroundColor: Colors.black,
                ),
                child: const Text('Approve KYC'),
              ),

              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: () => _rejectKyc(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Reject KYC'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70)),
      trailing: Text(value, style: const TextStyle(color: Colors.white)),
    );
  }

  Widget _docLink(String label, String? url) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70)),
      subtitle: Text(
        url ?? 'Not uploaded',
        style: const TextStyle(color: Colors.white54),
      ),
      trailing: url != null
          ? const Icon(Icons.open_in_new, color: Colors.tealAccent)
          : null,
      onTap: url != null
          ? () {
              // open in browser
            }
          : null,
    );
  }
}
