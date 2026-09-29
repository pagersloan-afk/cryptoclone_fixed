import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/common/helper/navigator/app_navigator.dart';
import 'package:ecommerce_app/presentation/admin/common/readable_field.dart';
import 'package:ecommerce_app/presentation/auth/pages/signin.dart';
import 'package:ecommerce_app/services/binance_portfolio_service.dart';
import 'package:ecommerce_app/services/portfolio_price_service.dart';
import 'package:ecommerce_app/services/price_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditUserPage extends StatefulWidget {
  final String userId;
  final Map<String, dynamic> userData;

  const EditUserPage({required this.userId, required this.userData, super.key});

  @override
  State<EditUserPage> createState() => _EditUserPageState();
}

class _EditUserPageState extends State<EditUserPage> {
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController walletController;
  late TextEditingController balanceController;

  final depositAmountController = TextEditingController();

  // Uses the existing Kraken-backed price service.
  final BinancePortfolioService _priceService = BinancePortfolioService();

  final List<String> supportedAssets = [
    'usd',
    'usdt',
    'doge',
    'ada',
    'avax',
    'axs',
    'bch',
    'bnb',
    'usdc',
    'btc',
    'dot',
    'a',
    'etc',
    'eth',
    'five',
    'kai',
    'link',
    'ltc',
    'pol',
    'shib',
    'sol',
    'trx',
    'uni',
    'xlm',
    'xrp',
    'xtz',
  ];

  String selectedAsset = 'btc';
  String selectedStatus = 'notVerified';

  @override
  void initState() {
    super.initState();

    firstNameController = TextEditingController(
      text: widget.userData['firstName'],
    );

    lastNameController = TextEditingController(
      text: widget.userData['lastName'],
    );

    emailController = TextEditingController(text: widget.userData['email']);

    walletController = TextEditingController(text: widget.userData['walletId']);

    balanceController = TextEditingController(
      text: widget.userData['accountBalance']?.toString() ?? '',
    );

    selectedStatus = widget.userData['status'] ?? 'notVerified';
  }

  void updateUser() async {
    await FirebaseFirestore.instance
        .collection('Users')
        .doc(widget.userId)
        .update({
          'firstName': firstNameController.text,
          'lastName': lastNameController.text,
          'email': emailController.text,
          'walletId': walletController.text,
          'accountBalance': double.tryParse(balanceController.text) ?? 0.0,
          'status': selectedStatus,
        });

    if (!mounted) return;

    Navigator.pop(context);
  }

  void deleteUser() async {
    await FirebaseFirestore.instance
        .collection('Users')
        .doc(widget.userId)
        .delete();

    if (!mounted) return;

    Navigator.pop(context);
  }

  Future<void> updateWalletBalanceFromPortfolio() async {
    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('Users')
          .doc(widget.userId)
          .get();

      final userData = userDoc.data();

      if (userData == null) return;

      final portfolioRaw = userData['portfolio_assets'];

      if (portfolioRaw == null || portfolioRaw is! Map) {
        return;
      }

      final portfolio = Map<String, dynamic>.from(portfolioRaw);

      final prices = await fetchLivePrices(portfolio.keys.toList());

      final totalValue = calculatePortfolioValue(portfolio, prices);

      await FirebaseFirestore.instance
          .collection('Users')
          .doc(widget.userId)
          .update({'accountBalance': totalValue});

      if (!mounted) return;

      setState(() {
        balanceController.text = totalValue.toStringAsFixed(2);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Wallet balance updated to '
            '\$${totalValue.toStringAsFixed(2)}',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to update wallet balance')),
      );
    }
  }

  Future<void> depositToWallet() async {
    final symbol = selectedAsset.toLowerCase();

    final fiatAmount = double.tryParse(depositAmountController.text) ?? 0.0;

    if (symbol.isEmpty || fiatAmount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid deposit input')));
      return;
    }

    try {
      final adminId = FirebaseFirestore.instance.app.options.projectId;

      // =========================================================
      // USD / FIAT DEPOSIT
      // =========================================================
      //
      // Existing behavior preserved.
      //
      if (symbol == 'usd') {
        final depositRef = FirebaseFirestore.instance
            .collection('deposits')
            .doc();

        await depositRef.set({
          'userId': widget.userId,
          'method': 'fiat',
          'network': 'bank',
          'amount': fiatAmount,
          'status': 'approved',
          'source': 'manual',
          'adminId': adminId,
          'timestamp': FieldValue.serverTimestamp(),
        });

        // Auto-credit wallet balance.
        await FirebaseFirestore.instance
            .collection('Users')
            .doc(widget.userId)
            .update({
              'accountBalance': FieldValue.increment(fiatAmount),
              'updatedAt': FieldValue.serverTimestamp(),
            });

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'USD deposit of '
              '\$${fiatAmount.toStringAsFixed(2)} '
              'credited and approved',
            ),
          ),
        );

        return;
      }

      // =========================================================
      // CRYPTO DEPOSIT
      // =========================================================
      //
      // IMPORTANT:
      // We no longer use fetchLivePrice() here.
      //
      // The old price lookup could use the unavailable
      // Binance/CoinGecko path and caused:
      //
      // "Failed to fetch asset price"
      //
      // We now use BinancePortfolioService, whose implementation
      // is Kraken-backed and has already been confirmed working.
      //

      final normalizedSymbol = symbol.toUpperCase();

      print(
        '💰 Admin crypto deposit: fetching '
        '$normalizedSymbol price from Kraken...',
      );

      final prices = await _priceService.fetchCurrentPrices([normalizedSymbol]);

      final assetPrice = prices[normalizedSymbol];

      print(
        '💵 Admin deposit price for '
        '$normalizedSymbol: $assetPrice',
      );

      if (assetPrice == null || assetPrice <= 0) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Unable to fetch the current '
              '$normalizedSymbol price. '
              'Please try again.',
            ),
          ),
        );

        return;
      }

      // USD value -> crypto amount.
      final assetAmount = fiatAmount / assetPrice;

      print(
        '🪙 Admin deposit calculation: '
        '\$$fiatAmount / \$$assetPrice '
        '= $assetAmount $normalizedSymbol',
      );

      // =========================================================
      // CREATE APPROVED DEPOSIT RECORD
      // =========================================================

      final depositRef = FirebaseFirestore.instance
          .collection('deposits')
          .doc();

      await depositRef.set({
        'userId': widget.userId,
        'method': 'crypto',
        'network': normalizedSymbol,
        'amount': fiatAmount,
        'assetAmount': assetAmount,
        'assetType': normalizedSymbol,
        'priceAtDeposit': assetPrice,
        'status': 'approved',
        'source': 'manual',
        'adminId': adminId,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // =========================================================
      // UPDATE CRYPTO HOLDINGS
      // =========================================================
      //
      // Keep the existing lowercase document ID behavior.
      //
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(widget.userId)
          .collection('holdings')
          .doc(symbol)
          .set({
            'symbol': symbol,
            'amount': FieldValue.increment(assetAmount),
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

      // =========================================================
      // UPDATE ACCOUNT BALANCE
      // =========================================================

      await FirebaseFirestore.instance
          .collection('Users')
          .doc(widget.userId)
          .update({
            'accountBalance': FieldValue.increment(fiatAmount),
            'updatedAt': FieldValue.serverTimestamp(),
          });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Crypto deposit of '
            '\$${fiatAmount.toStringAsFixed(2)} '
            'in $normalizedSymbol '
            'credited and approved',
          ),
        ),
      );
    } catch (e) {
      print('❌ Admin deposit failed: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to deposit to wallet: $e')),
      );
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    walletController.dispose();
    balanceController.dispose();
    depositAmountController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statusOptions = ['Verified', 'notVerified'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit User'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();

              if (!mounted) return;

              AppNavigator.pushAndRemove(context, const SigninPage());
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ReadableField(controller: firstNameController, label: 'First Name'),

            const SizedBox(height: 12),

            ReadableField(controller: lastNameController, label: 'Last Name'),

            const SizedBox(height: 12),

            ReadableField(controller: emailController, label: 'Email'),

            const SizedBox(height: 12),

            ReadableField(controller: walletController, label: 'Wallet ID'),

            const SizedBox(height: 12),

            ReadableField(
              controller: balanceController,
              label: 'Account Balance',
            ),

            const SizedBox(height: 12),

            // -------------------------------
            // STATUS DROPDOWN
            // -------------------------------
            Theme(
              data: Theme.of(context).copyWith(
                canvasColor: const Color(0xFF1A1A1A),
                textTheme: const TextTheme(
                  bodyMedium: TextStyle(color: Colors.white),
                ),
              ),
              child: DropdownButton<String>(
                dropdownColor: const Color(0xFF1A1A1A),
                value: statusOptions.contains(selectedStatus)
                    ? selectedStatus
                    : 'notVerified',
                style: const TextStyle(color: Colors.white),
                items: statusOptions.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(
                      status,
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value == null) return;

                  setState(() {
                    selectedStatus = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: updateUser, child: const Text('Update')),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: deleteUser,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Delete Account'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: updateWalletBalanceFromPortfolio,
              child: const Text('Update Account Balance from Portfolio'),
            ),

            const SizedBox(height: 30),

            const Text(
              'Deposit to Wallet',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            // -------------------------------
            // ASSET SYMBOL DROPDOWN
            // -------------------------------
            Theme(
              data: Theme.of(context).copyWith(
                canvasColor: const Color(0xFF1A1A1A),
                textTheme: const TextTheme(
                  bodyMedium: TextStyle(color: Colors.white),
                ),
              ),
              child: DropdownButtonFormField<String>(
                dropdownColor: const Color(0xFF1A1A1A),
                decoration: const InputDecoration(
                  labelText: 'Asset Symbol',
                  labelStyle: TextStyle(color: Colors.white),
                ),
                initialValue: selectedAsset,
                style: const TextStyle(color: Colors.white),
                items: supportedAssets.map((symbol) {
                  return DropdownMenuItem(
                    value: symbol,
                    child: Text(
                      symbol.toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value == null) return;

                  setState(() {
                    selectedAsset = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 12),

            ReadableField(controller: depositAmountController, label: 'Amount'),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: depositToWallet,
              child: const Text('Confirm Deposit'),
            ),
          ],
        ),
      ),
    );
  }
}
