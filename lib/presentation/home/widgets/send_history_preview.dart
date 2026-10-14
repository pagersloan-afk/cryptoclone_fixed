import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// Compact live list of the user's latest send requests.
/// Add const SendHistoryPreview() to the home screen where recent activity belongs.
class SendHistoryPreview extends StatelessWidget {
  const SendHistoryPreview({super.key});

  Color _statusColor(String status) {
    if (status == 'completed' || status == 'approved') return Colors.greenAccent;
    if (status == 'rejected' || status == 'failed') return Colors.redAccent;
    return Colors.orangeAccent;
  }

  String _statusText(String status) {
    if (status == 'completed' || status == 'approved') return 'Completed';
    if (status == 'rejected') return 'Unable to complete';
    if (status == 'failed') return 'Failed';
    return 'Processing';
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) {
      return const Center(child: Text('Sign in to view recent transfers.', style: TextStyle(color: Colors.white70)));
    }
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance.collection('sendRequests')
          .where('userId', isEqualTo: uid)
          .orderBy('timestamp', descending: true)
          .limit(3).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) return Text('Could not load recent transfers: ${snapshot.error}', style: const TextStyle(color: Colors.redAccent));
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        final docs = snapshot.data?.docs ?? [];
        if (docs.isEmpty) return const Text('No recent transfers.', style: TextStyle(color: Colors.white70));
        return Column(children: docs.map((doc) {
          final data = doc.data();
          final status = (data['status'] ?? 'pending').toString();
          final symbol = (data['symbol'] ?? '').toString().toUpperCase();
          final amount = (data['amount'] as num?)?.toDouble() ?? 0;
          final coins = (data['coinAmount'] as num?)?.toDouble() ?? 0;
          final timestampValue = data['timestamp'];
          final date = timestampValue is Timestamp ? timestampValue.toDate().toLocal().toString() : 'Just submitted';
          return Card(
            color: const Color(0xFF1D1E33),
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Icon(Icons.north_east, color: _statusColor(status)),
              title: Text('Send \$${amount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white)),
              subtitle: Text('${coins.toStringAsFixed(8)} $symbol · $date', maxLines: 2, style: const TextStyle(color: Colors.white70)),
              trailing: Text(_statusText(status), style: TextStyle(color: _statusColor(status), fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          );
        }).toList());
      },
    );
  }
}
