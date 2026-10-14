import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/screen/activity_screen.dart';
import 'package:ecommerce_app/models/transaction.dart' as model;
import 'package:ecommerce_app/widgets/activity_tile.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ActivityWidget extends StatelessWidget {
  final bool showAll;

  const ActivityWidget({super.key, this.showAll = false});

  String _asString(dynamic value, {String fallback = ''}) {
    if (value == null) return fallback;
    return value.toString();
  }

  String _formatAmount(dynamic value) {
    if (value == null) return '\$0.00';

    final amount = double.tryParse(value.toString());

    if (amount == null) return value.toString();

    return '\$${amount.toStringAsFixed(2)}';
  }

  DateTime? _asDateTime(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;

    if (value is String) {
      return DateTime.tryParse(value);
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    if (uid.isEmpty) {
      return const Center(
        child: Text(
          'Please sign in to view activity.',
          style: TextStyle(color: Colors.white70),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('Transactions')
          .where('userId', isEqualTo: uid)
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Could not load activity: ${snapshot.error}',
              style: const TextStyle(color: Colors.redAccent),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text(
              'No activity yet.',
              style: TextStyle(color: Colors.white70),
            ),
          );
        }

        final allTransactions = snapshot.data!.docs.map((doc) {
          final data = doc.data();

          return model.Transaction(
            type: _asString(data['type'], fallback: 'Transaction'),
            label: _asString(data['label'], fallback: 'Transaction'),
            date: _asString(data['date']),
            amount: _formatAmount(data['amount']),
            timestamp: _asDateTime(data['timestamp']),
          );
        }).toList();

        final visibleItems = showAll
            ? allTransactions
            : allTransactions.take(3).toList();

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!showAll)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Recent Activity',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ActivityScreen(),
                          ),
                        );
                      },
                      child: const Text('See all'),
                    ),
                  ],
                ),
              const SizedBox(height: 8),
              ...visibleItems.map((tx) => ActivityTile(tx)),
            ],
          ),
        );
      },
    );
  }
}
