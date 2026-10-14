import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

/// Admin-only UI. Firestore rules must require the admin custom claim.
class AdminSendApprovalScreen extends StatelessWidget {
  const AdminSendApprovalScreen({super.key});

  CollectionReference<Map<String, dynamic>> get _requests =>
      FirebaseFirestore.instance.collection('sendRequests');

  Future<void> _reject(BuildContext context, String requestId) async {
    try {
      final requestRef = _requests.doc(requestId);
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        final snapshot = await transaction.get(requestRef);
        if (!snapshot.exists || snapshot.data()?['status'] != 'pending') {
          throw StateError('This request is no longer pending.');
        }
        transaction.update(requestRef, {
          'status': 'rejected',
          'reviewedAt': FieldValue.serverTimestamp(),
        });
      });
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Send request rejected; its reservation is released.',
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not reject request: $e')));
      }
    }
  }

  Future<void> _complete(BuildContext context, String requestId) async {
    final db = FirebaseFirestore.instance;
    final requestRef = _requests.doc(requestId);
    final ledgerRef = db.collection('transactions').doc();
    final historyRef = db.collection('Transactions').doc();

    try {
      await db.runTransaction((transaction) async {
        final requestSnapshot = await transaction.get(requestRef);
        if (!requestSnapshot.exists) throw StateError('Request not found.');
        final request = requestSnapshot.data()!;
        if (request['status'] != 'pending') {
          throw StateError('This request has already been reviewed.');
        }

        final userId = (request['userId'] ?? '').toString();
        final symbol = (request['symbol'] ?? '')
            .toString()
            .trim()
            .toUpperCase();
        final recipient = (request['recipient'] ?? '').toString().trim();
        final usdAmount = (request['amount'] as num?)?.toDouble() ?? 0;
        final coinAmount = (request['coinAmount'] as num?)?.toDouble() ?? 0;
        if (userId.isEmpty ||
            symbol.isEmpty ||
            recipient.isEmpty ||
            !usdAmount.isFinite ||
            usdAmount <= 0 ||
            !coinAmount.isFinite ||
            coinAmount <= 0) {
          throw StateError('Request data is invalid.');
        }

        // This assumes holding document IDs are lowercase symbols, matching the
        // existing implementation. If your IDs differ, adjust this lookup.
        final holdingRef = db
            .collection('Users')
            .doc(userId)
            .collection('holdings')
            .doc(symbol.toLowerCase());
        final holdingSnapshot = await transaction.get(holdingRef);
        if (!holdingSnapshot.exists)
          throw StateError('User holding not found for $symbol.');
        final holding = holdingSnapshot.data()!;
        final currentAmount = (holding['amount'] as num?)?.toDouble() ?? 0;
        if (!currentAmount.isFinite || currentAmount < coinAmount) {
          throw StateError(
            'Insufficient holding balance to complete this request.',
          );
        }

        // Holding deduction, request completion, and ledger writes are atomic.
        transaction.update(holdingRef, {'amount': currentAmount - coinAmount});
        transaction.update(requestRef, {
          'status': 'completed',
          'reviewedAt': FieldValue.serverTimestamp(),
          'completedAt': FieldValue.serverTimestamp(),
        });
        transaction.set(ledgerRef, {
          'userId': userId,
          'type': 'send',
          'amount': usdAmount,
          'coinAmount': coinAmount,
          'recipient': recipient,
          'symbol': symbol,
          'status': 'completed',
          'sendRequestId': requestId,
          'timestamp': FieldValue.serverTimestamp(),
        });
        transaction.set(historyRef, {
          'userId': userId,
          'type': 'send',
          'label': 'Sent $symbol to $recipient',
          'recipient': recipient,
          'amount': usdAmount,
          'coinAmount': coinAmount,
          'symbol': symbol,
          'status': 'completed',
          'sendRequestId': requestId,
          'timestamp': FieldValue.serverTimestamp(),
        });
      });
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Transfer completed and holding balance updated.'),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not complete transfer: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const pageBg = Color(0xFF0D0E1C);
    const cardBg = Color(0xFF1D1E33);
    const primaryText = Colors.white;
    const secondaryText = Color(0xFFB8BBCB);

    return Scaffold(
      backgroundColor: pageBg,
      appBar: AppBar(
        title: const Text(
          'Send Transfer Requests',
          style: TextStyle(color: primaryText),
        ),
        backgroundColor: pageBg,
        foregroundColor: primaryText,
        iconTheme: const IconThemeData(color: primaryText),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _requests
            .where('status', isEqualTo: 'pending')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Could not load send requests: ${snapshot.error}',
                  style: const TextStyle(color: primaryText),
                ),
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(
              child: Text(
                'No pending send requests.',
                style: TextStyle(color: secondaryText, fontSize: 16),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data();
              final symbol = (data['symbol'] ?? '').toString().toUpperCase();
              final recipient = (data['recipient'] ?? '').toString();
              final userId = (data['userId'] ?? '').toString();
              final usdAmount = (data['amount'] as num?)?.toDouble() ?? 0;
              final coins = (data['coinAmount'] as num?)?.toDouble() ?? 0;
              final timestamp = data['timestamp'];
              final dateText = timestamp is Timestamp
                  ? timestamp.toDate().toLocal().toString()
                  : 'Just submitted';
              return Card(
                color: cardBg,
                surfaceTintColor: Colors.transparent,
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: Colors.white12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$symbol send request',
                        style: const TextStyle(
                          color: primaryText,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'User ID: $userId',
                        style: const TextStyle(color: secondaryText),
                      ),
                      Text(
                        'USD amount: \$${usdAmount.toStringAsFixed(2)}',
                        style: const TextStyle(color: primaryText),
                      ),
                      Text(
                        'Crypto amount: ${coins.toStringAsFixed(8)} $symbol',
                        style: const TextStyle(color: primaryText),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Destination address:',
                        style: TextStyle(color: secondaryText),
                      ),
                      const SizedBox(height: 3),
                      SelectableText(
                        recipient,
                        style: const TextStyle(
                          color: primaryText,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Submitted: $dateText',
                        style: const TextStyle(
                          color: secondaryText,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _reject(context, doc.id),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.redAccent,
                                side: const BorderSide(color: Colors.redAccent),
                              ),
                              icon: const Icon(Icons.close),
                              label: const Text(
                                'Reject',
                                style: TextStyle(color: Colors.redAccent),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _complete(context, doc.id),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(
                                Icons.check_circle_outline,
                                color: Colors.white,
                              ),
                              label: const Text(
                                'Complete transfer',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
