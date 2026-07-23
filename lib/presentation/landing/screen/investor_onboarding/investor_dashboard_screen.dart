import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class InvestorsDashboardPage extends StatefulWidget {
  final String userId;
  const InvestorsDashboardPage({super.key, required this.userId});

  @override
  State<InvestorsDashboardPage> createState() => _InvestorsDashboardPageState();
}

class _InvestorsDashboardPageState extends State<InvestorsDashboardPage> {
  bool isLoading = true;

  double totalPortfolioValue = 0.0;
  double totalReturns = 0.0;
  double availableBalance = 0.0;
  double lockedBalance = 0.0;
  double apy = 0.0;
  double monthlyReturn = 0.0;
  double maxLoanEligible = 0.0;

  List<Map<String, dynamic>> investments = [];
  List<Map<String, dynamic>> transactions = [];

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    final investorDoc = await FirebaseFirestore.instance
        .collection("Investors")
        .doc(widget.userId)
        .get();

    final walletDoc = await FirebaseFirestore.instance
        .collection("Wallets")
        .where("investorId", isEqualTo: widget.userId)
        .limit(1)
        .get();

    final txnDocs = await FirebaseFirestore.instance
        .collection("Transactions")
        .where("investorId", isEqualTo: widget.userId)
        .orderBy("timestamp", descending: true)
        .get();

    final invDocs = await FirebaseFirestore.instance
        .collection("Investments")
        .where("investorId", isEqualTo: widget.userId)
        .get();

    // Extract wallet
    if (walletDoc.docs.isNotEmpty) {
      final w = walletDoc.docs.first.data();
      availableBalance = (w["availableBalance"] ?? 0).toDouble();
      lockedBalance = (w["lockedBalance"] ?? 0).toDouble();
      totalPortfolioValue = availableBalance + lockedBalance;
    }

    // Extract investments
    investments = invDocs.docs.map((d) => d.data()).toList();

    // Extract transactions
    transactions = txnDocs.docs.map((d) => d.data()).toList();

    // Extract investor metrics
    totalReturns = (investorDoc["totalReturns"] ?? 0).toDouble();
    apy = (investorDoc["apy"] ?? 0).toDouble();
    monthlyReturn = (investorDoc["monthlyReturn"] ?? 0).toDouble();
    maxLoanEligible = (investorDoc["maxLoanEligible"] ?? 0).toDouble();

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Investor Dashboard"),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.tealAccent),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  _heroCard(),
                  const SizedBox(height: 20),
                  _gridSection(),
                ],
              ),
            ),
    );
  }

  // ---------------- HERO CARD ----------------

  Widget _heroCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: _gp1CardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Portfolio Value",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "\$${totalPortfolioValue.toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.tealAccent,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Total Returns: \$${totalReturns.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ---------------- GRID SECTION ----------------

  Widget _gridSection() {
    return Column(
      children: [
        _walletCard(),
        const SizedBox(height: 20),
        _activeInvestmentsCard(),
        const SizedBox(height: 20),
        _returnsCard(),
        const SizedBox(height: 20),
        _loanEligibilityCard(),
        const SizedBox(height: 20),
        _transactionsCard(),
      ],
    );
  }

  // ---------------- CARDS ----------------

  Widget _walletCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _gp1CardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Wallet & Liquidity",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Available: \$${availableBalance.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 24, color: Colors.tealAccent),
          ),
          Text(
            "Locked: \$${lockedBalance.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () {}, child: const Text("Deposit Funds")),
        ],
      ),
    );
  }

  Widget _activeInvestmentsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _gp1CardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Active Investments",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          ...investments.map(
            (inv) => ListTile(
              title: Text(
                inv["name"],
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                "Amount: \$${inv["amount"]}",
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: Text(
                inv["status"],
                style: const TextStyle(color: Colors.tealAccent),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _returnsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _gp1CardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Returns & Yield",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "APY: ${apy.toStringAsFixed(2)}%",
            style: const TextStyle(fontSize: 24, color: Colors.tealAccent),
          ),
          Text(
            "Monthly Return: \$${monthlyReturn.toStringAsFixed(2)}",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _loanEligibilityCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _gp1CardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Loan Eligibility",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Eligible Amount: \$${maxLoanEligible.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 28, color: Colors.tealAccent),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () {}, child: const Text("Apply for Loan")),
        ],
      ),
    );
  }

  Widget _transactionsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _gp1CardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Transactions",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          ...transactions.map(
            (txn) => ListTile(
              title: Text(
                txn["type"],
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                txn["timestamp"].toDate().toString(),
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: Text(
                "\$${txn["amount"]}",
                style: const TextStyle(color: Colors.tealAccent),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- GP1 CARD DECORATION ----------------

  BoxDecoration _gp1CardDecoration() {
    return BoxDecoration(
      color: Colors.white.withOpacity(0.05),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withOpacity(0.1)),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.2),
          blurRadius: 20,
          spreadRadius: 1,
        ),
      ],
    );
  }
}
