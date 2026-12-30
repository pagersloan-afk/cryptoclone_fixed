import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DepositSheet extends StatefulWidget {
  const DepositSheet({super.key});

  @override
  State<DepositSheet> createState() => _DepositSheetState();
}

class _DepositSheetState extends State<DepositSheet> {
  final TextEditingController _amountController = TextEditingController();

  final List<String> _networks = ['BTC', 'ETH', 'SOL', 'MATIC', 'USDT', 'XRP'];

  String _selectedNetwork = 'ETH';

  Map<String, String> walletAddresses = {};
  bool isLoading = true;
  bool isSubmitting = false;
  String? loadError;

  @override
  void initState() {
    super.initState();
    _loadWalletAddresses();
  }

  Future<void> _loadWalletAddresses() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('SystemConfig')
          .doc('depositWallets')
          .get();

      final rawData = doc.data() ?? <String, dynamic>{};

      final addresses = <String, String>{};
      for (final entry in rawData.entries) {
        if (entry.value is String) {
          addresses[entry.key] = entry.value as String;
        }
      }

      if (!mounted) return;

      setState(() {
        walletAddresses = addresses;
        loadError = doc.exists
            ? null
            : 'Deposit wallet configuration was not found.';
        isLoading = false;
      });
    } catch (e, stackTrace) {
      debugPrint('Failed to load deposit wallets: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      setState(() {
        loadError = 'Could not load deposit wallets: $e';
        isLoading = false;
      });
    }
  }

  Future<void> _handleDeposit() async {
    if (isSubmitting) return;

    final depositAmount = double.tryParse(_amountController.text.trim()) ?? 0.0;

    if (!depositAmount.isFinite || depositAmount < 50) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Minimum deposit is \$50 USD')),
      );
      return;
    }

    final wallet = walletAddresses[_selectedNetwork];

    if (wallet == null || wallet.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No wallet address configured for $_selectedNetwork'),
        ),
      );
      return;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please sign in again.')));
      return;
    }

    setState(() => isSubmitting = true);

    try {
      await FirebaseFirestore.instance.collection('deposits').add({
        'userId': uid,
        'amount': depositAmount,
        'network': _selectedNetwork,
        'walletAddress': wallet,
        'status': 'pending',
        'timestamp': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: const Color(0xFF1D1E33),
          title: const Text(
            'Deposit Submitted',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Your deposit request has been successfully submitted. '
            'It will be reflected after admin approval.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );

      if (!mounted) return;

      // Return success to HomePage after the request is saved.
      Navigator.of(context).pop('success');
    } on FirebaseException catch (e, stackTrace) {
      debugPrint('Deposit Firestore error: ${e.code}: ${e.message}');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Deposit failed (${e.code}): '
            '${e.message ?? 'Please try again.'}',
          ),
          duration: const Duration(seconds: 6),
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('Deposit error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Deposit failed: $e')));
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        height: 220,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final walletAddress = walletAddresses[_selectedNetwork] ?? '';

    final isValid = walletAddress.trim().length > 10;

    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF1D1E33),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Deposit Funds',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Send crypto to the wallet address below.\n'
                'Minimum deposit is \$50 USD.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              if (loadError != null) ...[
                const SizedBox(height: 16),
                Text(
                  loadError!,
                  style: const TextStyle(color: Colors.redAccent),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      isLoading = true;
                      loadError = null;
                    });
                    _loadWalletAddresses();
                  },
                  child: const Text('Retry loading wallets'),
                ),
              ],
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: _selectedNetwork,
                dropdownColor: const Color(0xFF1D1E33),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Select Network',
                  labelStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.white10,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _networks.map((network) {
                  return DropdownMenuItem(value: network, child: Text(network));
                }).toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() => _selectedNetwork = val);
                  }
                },
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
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
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        isValid ? walletAddress : 'No wallet address available',
                        style: const TextStyle(color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy, color: Colors.white),
                      onPressed: isValid
                          ? () async {
                              await Clipboard.setData(
                                ClipboardData(text: walletAddress),
                              );
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Wallet address copied'),
                                ),
                              );
                            }
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (isValid)
                QrImageView(
                  data: walletAddress,
                  version: QrVersions.auto,
                  size: 120,
                  backgroundColor: Colors.white,
                ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isSubmitting || !isValid ? null : _handleDeposit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    disabledBackgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isSubmitting
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Confirm Deposit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
