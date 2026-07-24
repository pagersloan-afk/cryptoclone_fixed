import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDepositApprovalScreen extends StatelessWidget {
  const AdminDepositApprovalScreen({super.key});

  Future<void> _approveDeposit(
    String depositId,
    Map<String, dynamic> deposit,
  ) async {
    final userId = deposit['userId'] ?? '';
    final method = (deposit['method'] ?? 'fiat').toString().toLowerCase();
    final depositAmount = (deposit['amount'] as num?)?.toDouble() ?? 0.0;

    final userRef = FirebaseFirestore.instance.collection('Users').doc(userId);

    // ⭐ Mark deposit as approved
    await FirebaseFirestore.instance
        .collection('deposits')
        .doc(depositId)
        .update({'status': 'approved'});

    // ⭐ Update USER accountBalance (always)
    await FirebaseFirestore.instance.runTransaction((transaction) async {
      final userSnap = await transaction.get(userRef);
      double prevBalance = 0.0;

      if (userSnap.exists) {
        final userData = userSnap.data() as Map<String, dynamic>;
        final rawBalance = userData['accountBalance'];
        if (rawBalance != null) {
          prevBalance =
              double.tryParse(rawBalance.toString().replaceAll(',', '')) ?? 0.0;
        }
      }

      final newBalance = prevBalance + depositAmount;

      transaction.update(userRef, {
        'accountBalance': newBalance,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // ⭐ CRYPTO DEPOSIT HANDLING
      if (method == 'crypto') {
        final assetAmount = (deposit['assetAmount'] as num?)?.toDouble() ?? 0.0;
        final assetType = (deposit['assetType'] ?? '').toString().toUpperCase();

        if (assetAmount > 0 && assetType.isNotEmpty) {
          final holdingRef = userRef.collection('holdings').doc(assetType);
          final holdingSnap = await transaction.get(holdingRef);

          double prevAmount = 0.0;
          if (holdingSnap.exists) {
            final data = holdingSnap.data() as Map<String, dynamic>;
            prevAmount = (data['amount'] as num?)?.toDouble() ?? 0.0;
          }

          final newAmount = prevAmount + assetAmount;

          transaction.set(holdingRef, {
            'symbol': assetType,
            'amount': newAmount,
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        }
      }
    });

    // ⭐ FIAT USD DEPOSIT HANDLING (NEW)
    if (method == 'fiat' || method == 'usd') {
      // Update investor wallet balance
      final walletQuery = await FirebaseFirestore.instance
          .collection('Wallets')
          .where('investorId', isEqualTo: userId)
          .limit(1)
          .get();

      if (walletQuery.docs.isNotEmpty) {
        final walletDoc = walletQuery.docs.first.reference;

        await walletDoc.update({
          'availableBalance': FieldValue.increment(depositAmount),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }

      // Update investor portfolio totals
      final investorRef = FirebaseFirestore.instance
          .collection('Investors')
          .doc(userId);

      await investorRef.update({
        'totalInvested': FieldValue.increment(depositAmount),
        'portfolioValue': FieldValue.increment(depositAmount),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }

    // ⭐ Log transaction
    await FirebaseFirestore.instance.collection('Transactions').add({
      'userId': userId,
      'type': 'deposit',
      'label':
          'Deposit of \$${depositAmount.toStringAsFixed(2)} (${method.toUpperCase()})',
      'date': DateTime.now().toString(),
      'amount': '+\$${depositAmount.toStringAsFixed(2)}',
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Approve Deposits')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('deposits')
            .where('status', isEqualTo: 'pending')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final pendingDeposits = snapshot.data!.docs;

          if (pendingDeposits.isEmpty) {
            return const Center(child: Text('No pending deposits'));
          }

          return ListView.builder(
            itemCount: pendingDeposits.length,
            itemBuilder: (context, index) {
              final doc = pendingDeposits[index];
              final data = doc.data() as Map<String, dynamic>;
              final method = (data['method'] ?? 'fiat').toString();

              return ListTile(
                title: Text(
                  'Deposit (${method.toUpperCase()}) via ${data['network']}',
                ),
                subtitle: Text('Amount: \$${data['amount']}'),
                trailing: ElevatedButton(
                  onPressed: () => _approveDeposit(doc.id, data),
                  child: const Text('Approve'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
