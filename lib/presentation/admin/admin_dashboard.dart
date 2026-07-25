import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/common/helper/navigator/app_navigator.dart';
import 'package:ecommerce_app/presentation/admin/admin_deposit_approval_screen.dart';
import 'package:ecommerce_app/presentation/auth/pages/signin.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/services/price_service.dart';
import 'package:ecommerce_app/services/portfolio_price_service.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(0),
        children: [
          const SystemWalletEditor(),
          const Divider(),
          const IBMKeysEditor(),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminDepositApprovalScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.account_balance_wallet),
              label: const Text('Approve Deposits'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ),
          const Divider(),
          SizedBox(height: 400, child: const UserListView()),
        ],
      ),
    );
  }
}

class SystemWalletEditor extends StatefulWidget {
  const SystemWalletEditor({super.key});

  @override
  State<SystemWalletEditor> createState() => _SystemWalletEditorState();
}

class _SystemWalletEditorState extends State<SystemWalletEditor> {
  final Map<String, TextEditingController> controllers = {};
  final List<String> supportedAssets = ['BTC', 'ETH', 'USDT', 'XRP'];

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
            controllers[asset]?.text = doc[asset] ?? '';
          }
        });
  }

  Future<void> updateWallets() async {
    final data = {
      for (var asset in supportedAssets) asset: controllers[asset]?.text ?? '',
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
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 240,
            child: SingleChildScrollView(
              child: Column(
                children: supportedAssets.map((asset) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ReadableField(
                      controller: controllers[asset]!,
                      label: '$asset Wallet Address',
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: updateWallets,
            child: const Text('Save Wallets'),
          ),
        ],
      ),
    );
  }
}

class IBMKeysEditor extends StatefulWidget {
  const IBMKeysEditor({super.key});

  @override
  State<IBMKeysEditor> createState() => _IBMKeysEditorState();
}

class _IBMKeysEditorState extends State<IBMKeysEditor> {
  final List<TextEditingController> keyControllers = List.generate(
    5,
    (_) => TextEditingController(),
  );

  @override
  void initState() {
    super.initState();
    FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('ibmKeys')
        .get()
        .then((doc) {
          if (doc.exists) {
            final keys = List<String>.from(doc['keys'] ?? []);
            for (int i = 0; i < keys.length && i < 5; i++) {
              keyControllers[i].text = keys[i];
            }
          }
        });
  }

  Future<void> saveKeys() async {
    final keys = keyControllers
        .map((c) => c.text.trim())
        .where((k) => k.isNotEmpty)
        .toList();

    if (keys.length > 5) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Maximum 5 keys allowed')));
      return;
    }

    await FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('ibmKeys')
        .set({'keys': keys});

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('IBM Keys updated')));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'IBM Product Keys',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        ...List.generate(5, (i) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ReadableField(
              controller: keyControllers[i],
              label: 'Key ${i + 1}',
            ),
          );
        }),
        const SizedBox(height: 16),
        ElevatedButton(onPressed: saveKeys, child: const Text('Save Keys')),
      ],
    );
  }
}

class UserListView extends StatelessWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('Users').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const CircularProgressIndicator();
        final users = snapshot.data!.docs;

        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            final data = user.data() as Map<String, dynamic>;

            return ListTile(
              title: Text('${data['firstName']} ${data['lastName']}'),
              subtitle: Text(
                'Email: ${data['email']}\nStatus: ${data['status'] ?? 'notVerified'}',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        EditUserPage(userId: user.id, userData: data),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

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
    Navigator.pop(context);
  }

  void deleteUser() async {
    await FirebaseFirestore.instance
        .collection('Users')
        .doc(widget.userId)
        .delete();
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
      if (portfolioRaw == null || portfolioRaw is! Map) return;

      final portfolio = Map<String, dynamic>.from(portfolioRaw);
      final prices = await fetchLivePrices(portfolio.keys.toList());
      final totalValue = calculatePortfolioValue(portfolio, prices);

      await FirebaseFirestore.instance
          .collection('Users')
          .doc(widget.userId)
          .update({'accountBalance': totalValue});

      setState(() {
        balanceController.text = totalValue.toStringAsFixed(2);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Wallet balance updated to \$${totalValue.toStringAsFixed(2)}',
          ),
        ),
      );
    } catch (e) {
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

      // ⭐ FIAT USD DEPOSIT — AUTO APPROVE + CREDIT
      if (symbol == 'usd') {
        final depositRef = FirebaseFirestore.instance
            .collection('deposits')
            .doc();

        await depositRef.set({
          'userId': widget.userId,
          'method': 'fiat',
          'network': 'bank',
          'amount': fiatAmount,
          'status': 'approved', // auto‑approved
          'source': 'manual',
          'adminId': adminId,
          'timestamp': FieldValue.serverTimestamp(),
        });

        // Auto‑credit wallet balance
        await FirebaseFirestore.instance
            .collection('Users')
            .doc(widget.userId)
            .update({
              'accountBalance': FieldValue.increment(fiatAmount),
              'updatedAt': FieldValue.serverTimestamp(),
            });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'USD deposit of \$${fiatAmount.toStringAsFixed(2)} credited and approved',
            ),
          ),
        );
        return;
      }

      // ⭐ CRYPTO DEPOSIT — AUTO APPROVE + CREDIT
      final assetPrice = await fetchLivePrice(symbol);
      if (assetPrice == null || assetPrice <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to fetch asset price')),
        );
        return;
      }

      final assetAmount = fiatAmount / assetPrice;

      final depositRef = FirebaseFirestore.instance
          .collection('deposits')
          .doc();

      await depositRef.set({
        'userId': widget.userId,
        'method': 'crypto',
        'network': symbol.toUpperCase(),
        'amount': fiatAmount,
        'assetAmount': assetAmount,
        'assetType': symbol.toUpperCase(),
        'priceAtDeposit': assetPrice,
        'status': 'approved', // ⭐ FIXED — auto‑approved
        'source': 'manual',
        'adminId': adminId,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Update holdings immediately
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

      // Auto‑credit wallet balance
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(widget.userId)
          .update({
            'accountBalance': FieldValue.increment(fiatAmount),
            'updatedAt': FieldValue.serverTimestamp(),
          });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Crypto deposit of \$${fiatAmount.toStringAsFixed(2)} in $symbol credited and approved',
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to deposit to wallet')),
      );
    }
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
            // FIXED STATUS DROPDOWN (WHITE TEXT)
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
                onChanged: (value) => setState(() => selectedStatus = value!),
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
            // FIXED ASSET SYMBOL DROPDOWN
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
                onChanged: (value) => setState(() => selectedAsset = value!),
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

class ReadableField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const ReadableField({
    super.key,
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white), // FIXED
        filled: true,
        fillColor: const Color(0xFF1A1A1A),
        border: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white54),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white54),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.deepPurple, width: 2),
        ),
      ),
    );
  }
}
