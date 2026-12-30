import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AdminDepositApprovalScreen extends StatefulWidget {
  const AdminDepositApprovalScreen({super.key});

  @override
  State<AdminDepositApprovalScreen> createState() =>
      _AdminDepositApprovalScreenState();
}

class _AdminDepositApprovalScreenState
    extends State<AdminDepositApprovalScreen> {
  final Set<String> _processing = {};

  double _asDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(
          (value ?? '0').toString().replaceAll(',', '').replaceAll('\$', '').trim(),
        ) ??
        0;
  }

  DateTime? _asDate(dynamic value) {
    if (value is Timestamp) return value.toDate().toLocal();
    if (value is DateTime) return value.toLocal();
    if (value is String) return DateTime.tryParse(value)?.toLocal();
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value).toLocal();
    return null;
  }

  String _userName(Map<String, dynamic> user) {
    final fullName = [
      user['firstName'],
      user['lastName'],
    ].where((v) => v != null && v.toString().trim().isNotEmpty).join(' ').trim();
    return fullName.isNotEmpty
        ? fullName
        : (user['fullName'] ?? user['name'] ?? 'Name not provided').toString();
  }

  Future<void> _approveDeposit(
    String depositId,
    Map<String, dynamic> deposit,
  ) async {
    if (_processing.contains(depositId)) return;
    setState(() => _processing.add(depositId));

    try {
      final db = FirebaseFirestore.instance;
      final userId = (deposit['userId'] ?? '').toString();
      if (userId.isEmpty) {
        throw Exception('This deposit has no user ID. It cannot be approved.');
      }

      final amount = _asDouble(deposit['amount']);
      if (amount <= 0) throw Exception('Deposit amount is invalid.');

      final method = (deposit['method'] ?? 'crypto').toString().toLowerCase();
      final depositRef = db.collection('deposits').doc(depositId);
      final userRef = db.collection('Users').doc(userId);

      DocumentReference<Map<String, dynamic>>? walletRef;
      if (method == 'fiat' || method == 'usd') {
        final wallets = await db
            .collection('Wallets')
            .where('investorId', isEqualTo: userId)
            .limit(1)
            .get();
        if (wallets.docs.isNotEmpty) walletRef = wallets.docs.first.reference;
      }

      final transactionRef = db.collection('Transactions').doc();
      final assetType = (deposit['assetType'] ?? '').toString().toUpperCase();
      final assetAmount = _asDouble(deposit['assetAmount']);
      final holdingRef = assetType.isNotEmpty
          ? userRef.collection('holdings').doc(assetType)
          : null;

      await db.runTransaction((tx) async {
        final depositSnap = await tx.get(depositRef);
        if (!depositSnap.exists) {
          throw Exception('Deposit request no longer exists.');
        }
        final currentDeposit = depositSnap.data() ?? {};
        if ((currentDeposit['status'] ?? '').toString().toLowerCase() !=
            'pending') {
          throw Exception('This deposit has already been processed.');
        }

        final userSnap = await tx.get(userRef);
        if (!userSnap.exists) {
          throw Exception('The user profile could not be found.');
        }

        final walletSnap = walletRef == null ? null : await tx.get(walletRef);
        final holdingSnap = (method == 'crypto' &&
                holdingRef != null &&
                assetAmount > 0)
            ? await tx.get(holdingRef)
            : null;

        final userData = userSnap.data() ?? {};
        final previousBalance = _asDouble(userData['accountBalance']);
        tx.update(userRef, {
          'accountBalance': previousBalance + amount,
          'updatedAt': FieldValue.serverTimestamp(),
        });

        if ((method == 'fiat' || method == 'usd') &&
            walletRef != null &&
            walletSnap != null &&
            walletSnap.exists) {
          tx.update(walletRef, {
            'availableBalance': FieldValue.increment(amount),
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }

        if (method == 'crypto' &&
            holdingRef != null &&
            assetAmount > 0 &&
            assetType.isNotEmpty) {
          final previousAsset = holdingSnap?.exists == true
              ? _asDouble(holdingSnap?.data()?['amount'])
              : 0.0;
          tx.set(holdingRef, {
            'symbol': assetType,
            'amount': previousAsset + assetAmount,
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        }

        tx.update(depositRef, {
          'status': 'approved',
          'approvedAt': FieldValue.serverTimestamp(),
        });

        tx.set(transactionRef, {
          'userId': userId,
          'type': 'deposit',
          'label': 'Deposit of \$${amount.toStringAsFixed(2)} (${method.toUpperCase()})',
          'amount': amount,
          'currency': 'USD',
          'status': 'completed',
          'depositId': depositId,
          'network': deposit['network'] ?? '',
          'timestamp': FieldValue.serverTimestamp(),
        });
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Deposit approved and account balances updated.'),
          backgroundColor: Color(0xFF087F5B),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not approve deposit: $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _processing.remove(depositId));
    }
  }

  Widget _detail(String label, String value, {bool selectable = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 122,
            child: Text(label,
                style: const TextStyle(color: Colors.white54, fontSize: 12)),
          ),
          Expanded(
            child: selectable
                ? SelectableText(value,
                    style: const TextStyle(color: Colors.white, fontSize: 13))
                : Text(value,
                    style: const TextStyle(color: Colors.white, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _depositCard(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    final uid = (data['userId'] ?? '').toString();
    final amount = _asDouble(data['amount']);
    final method = (data['method'] ?? 'crypto').toString().toUpperCase();
    final network = (data['network'] ?? data['assetType'] ?? 'Not specified')
        .toString();
    final created = _asDate(data['timestamp'] ?? data['createdAt']);
    final dateText = created == null
        ? 'Submission time not available'
        : DateFormat('MMM d, yyyy • h:mm:ss a').format(created);
    final busy = _processing.contains(doc.id);

    return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      future: uid.isEmpty
          ? null
          : FirebaseFirestore.instance.collection('Users').doc(uid).get(),
      builder: (context, userSnapshot) {
        final user = userSnapshot.data?.data() ?? <String, dynamic>{};
        final name = _userName(user);
        final email = (user['email'] ?? user['emailAddress'] ?? 'Email not provided')
            .toString();

        return Card(
          color: const Color(0xFF1B1A20),
          margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.white.withOpacity(.08)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFF30263A),
                      child: Icon(Icons.account_balance_wallet_outlined,
                          color: Colors.deepPurpleAccent),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Deposit • $method via $network',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16)),
                          const SizedBox(height: 5),
                          Text('\$${amount.toStringAsFixed(2)} USD',
                              style: const TextStyle(
                                  color: Colors.tealAccent,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('PENDING',
                          style: TextStyle(
                              color: Colors.orangeAccent,
                              fontSize: 10,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 17),
                const Divider(color: Colors.white12),
                const SizedBox(height: 12),
                const Text('CUSTOMER DETAILS',
                    style: TextStyle(
                        color: Colors.tealAccent,
                        fontSize: 11,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                if (userSnapshot.connectionState == ConnectionState.waiting)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: LinearProgressIndicator(minHeight: 2),
                  ),
                _detail('Name', name),
                _detail('Email', email, selectable: true),
                _detail('User ID', uid.isEmpty ? 'Not recorded' : uid,
                    selectable: true),
                _detail('Submitted', dateText),
                _detail('Deposit ID', doc.id, selectable: true),
                const SizedBox(height: 5),
                const Divider(color: Colors.white12),
                const SizedBox(height: 12),
                const Text('DEPOSIT DETAILS',
                    style: TextStyle(
                        color: Colors.tealAccent,
                        fontSize: 11,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                _detail('Payment method', method),
                _detail('Network / currency', network),
                if (data['assetType'] != null)
                  _detail('Asset', data['assetType'].toString()),
                if (data['assetAmount'] != null)
                  _detail('Asset amount', data['assetAmount'].toString()),
                if (data['walletAddress'] != null)
                  _detail('Destination wallet', data['walletAddress'].toString(),
                      selectable: true),
                if (data['transactionHash'] != null)
                  _detail('Transaction hash', data['transactionHash'].toString(),
                      selectable: true),
                if (data['reference'] != null)
                  _detail('Reference', data['reference'].toString(),
                      selectable: true),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: busy
                        ? null
                        : () => _approveDeposit(doc.id, data),
                    icon: busy
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.verified_outlined),
                    label: Text(busy ? 'Approving…' : 'Approve deposit'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF087F5B),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141318),
      appBar: AppBar(
        backgroundColor: const Color(0xFF141318),
        foregroundColor: Colors.white,
        title: const Text('Approve Deposits',
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('deposits')
            .where('status', isEqualTo: 'pending')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Unable to load deposit requests:\n${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.redAccent)),
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = [...?snapshot.data?.docs];
          docs.sort((a, b) {
            final aDate = _asDate(a.data()['timestamp']);
            final bDate = _asDate(b.data()['timestamp']);
            if (aDate == null && bDate == null) return 0;
            if (aDate == null) return 1;
            if (bDate == null) return -1;
            return bDate.compareTo(aDate);
          });

          if (docs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.inbox_outlined,
                      color: Colors.white38, size: 48),
                  SizedBox(height: 12),
                  Text('No pending deposit requests',
                      style: TextStyle(color: Colors.white70, fontSize: 15)),
                ],
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 12),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
                child: Text(
                  '${docs.length} pending ${docs.length == 1 ? 'request' : 'requests'}',
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ),
              ...docs.map(_depositCard),
            ],
          );
        },
      ),
    );
  }
}
