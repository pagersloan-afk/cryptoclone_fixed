import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminWireInstructionsScreen extends StatefulWidget {
  const AdminWireInstructionsScreen({super.key});

  @override
  State<AdminWireInstructionsScreen> createState() =>
      _AdminWireInstructionsScreenState();
}

class _AdminWireInstructionsScreenState
    extends State<AdminWireInstructionsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _bankNameController = TextEditingController();
  final _accountNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _routingNumberController = TextEditingController();
  final _swiftCodeController = TextEditingController();
  final _memoController = TextEditingController();

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadInstructions();
  }

  Future<void> _loadInstructions() async {
    final doc = await FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('wireInstructions')
        .get();

    final data = doc.data() ?? {};

    _bankNameController.text = data['bankName'] ?? '';
    _accountNameController.text = data['accountName'] ?? '';
    _accountNumberController.text = data['accountNumber'] ?? '';
    _routingNumberController.text = data['routingNumber'] ?? '';
    _swiftCodeController.text = data['swiftCode'] ?? '';
    _memoController.text = data['memo'] ?? '';

    setState(() => _loading = false);
  }

  Future<void> _saveInstructions() async {
    if (!_formKey.currentState!.validate()) return;

    await FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('wireInstructions')
        .set({
          'bankName': _bankNameController.text.trim(),
          'accountName': _accountNameController.text.trim(),
          'accountNumber': _accountNumberController.text.trim(),
          'routingNumber': _routingNumberController.text.trim(),
          'swiftCode': _swiftCodeController.text.trim(),
          'memo': _memoController.text.trim(),
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Wire instructions updated')));
  }

  @override
  void dispose() {
    _bankNameController.dispose();
    _accountNameController.dispose();
    _accountNumberController.dispose();
    _routingNumberController.dispose();
    _swiftCodeController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Wire Instructions')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _bankNameController,
                decoration: const InputDecoration(labelText: 'Bank Name'),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _accountNameController,
                decoration: const InputDecoration(labelText: 'Account Name'),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _accountNumberController,
                decoration: const InputDecoration(labelText: 'Account Number'),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _routingNumberController,
                decoration: const InputDecoration(labelText: 'Routing Number'),
              ),
              TextFormField(
                controller: _swiftCodeController,
                decoration: const InputDecoration(labelText: 'SWIFT Code'),
              ),
              TextFormField(
                controller: _memoController,
                decoration: const InputDecoration(
                  labelText: 'Memo / Reference Code',
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveInstructions,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
