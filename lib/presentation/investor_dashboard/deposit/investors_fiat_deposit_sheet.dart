import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class InvestorFiatDepositSheet extends StatefulWidget {
  const InvestorFiatDepositSheet({super.key});

  @override
  State<InvestorFiatDepositSheet> createState() =>
      _InvestorFiatDepositSheetState();
}

class _InvestorFiatDepositSheetState extends State<InvestorFiatDepositSheet> {
  final TextEditingController _amountController = TextEditingController();
  Map<String, dynamic> _wire = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadWireInstructions();
  }

  Future<void> _loadWireInstructions() async {
    final doc = await FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('wireInstructions')
        .get();

    setState(() {
      _wire = doc.data() ?? {};
      _loading = false;
    });
  }

  Future<void> _handleDeposit() async {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Enter a valid amount')));
      return;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('User not authenticated')));
      return;
    }

    await FirebaseFirestore.instance.collection('deposits').add({
      'userId': uid,
      'amount': amount,
      'method': 'fiat',
      'network': 'USD',
      'wire': {
        'bankName': _wire['bankName'],
        'accountName': _wire['accountName'],
        'accountNumber': _wire['accountNumber'],
        'routingNumber': _wire['routingNumber'],
        'swiftCode': _wire['swiftCode'],
        'memo': _wire['memo'],
      },
      'status': 'pending',
      'timestamp': FieldValue.serverTimestamp(),
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0A0F29),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Deposit Request Submitted',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: const Text(
          'Please complete the wire transfer using the instructions shown.\n\n'
          'Your balance will update after admin approval.',
          style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text(
              'OK',
              style: TextStyle(
                color: Colors.tealAccent,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFF1D1E33),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Deposit via Wire (USD)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Use the wire instructions below to send funds. '
              'Admin will approve once the transfer is confirmed.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            _buildWireRow('Bank Name', _wire['bankName']),
            _buildWireRow('Account Name', _wire['accountName']),
            _buildWireRow('Account Number', _wire['accountNumber']),
            _buildWireRow('Routing Number', _wire['routingNumber']),
            _buildWireRow('SWIFT Code', _wire['swiftCode']),
            _buildWireRow('Memo / Reference Code', _wire['memo']),
            const SizedBox(height: 20),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Enter deposit amount (USD)',
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _handleDeposit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Submit Deposit Request'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWireRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              value?.toString() ?? '-',
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
