import 'package:ecommerce_app/presentation/admin/common/readable_field.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SystemWalletEditor extends StatefulWidget {
  const SystemWalletEditor({super.key});

  @override
  State<SystemWalletEditor> createState() => _SystemWalletEditorState();
}

class _SystemWalletEditorState extends State<SystemWalletEditor> {
  final supportedAssets = ['BTC', 'ETH', 'USDT', 'XRP'];
  final controllers = <String, TextEditingController>{};

  @override
  void initState() {
    super.initState();
    for (var asset in supportedAssets) {
      controllers[asset] = TextEditingController();
    }

    FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('depositWallets')
        .get()
        .then((doc) {
          for (var asset in supportedAssets) {
            controllers[asset]!.text = doc[asset] ?? '';
          }
        });
  }

  Future<void> updateWallets() async {
    final data = {
      for (var asset in supportedAssets) asset: controllers[asset]!.text,
    };

    await FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('depositWallets')
        .set(data);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Wallet addresses updated')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Deposit Wallet Addresses',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          ...supportedAssets.map((asset) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ReadableField(
                controller: controllers[asset]!,
                label: '$asset Wallet Address',
              ),
            );
          }),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: updateWallets, child: const Text('Save')),
        ],
      ),
    );
  }
}
