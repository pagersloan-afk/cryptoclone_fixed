import 'package:ecommerce_app/presentation/investor_dashboard/repository/investor_portfolio_repository.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class InvestorsDashboardPage extends StatefulWidget {
  final String userId;
  const InvestorsDashboardPage({super.key, required this.userId});

  @override
  State<InvestorsDashboardPage> createState() => _InvestorsDashboardPageState();
}

class _InvestorsDashboardPageState extends State<InvestorsDashboardPage> {
  bool isLoading = true;

  late Map<String, dynamic> portfolio;
  late Map<String, dynamic> wallet;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    // ⭐ Load portfolio using your correct repository
    final repo = InvestorPortfolioRepository();
    portfolio = await repo.load(widget.userId);

    // ⭐ Load wallet
    final walletDoc = await FirebaseFirestore.instance
        .collection("Wallets")
        .where("investorId", isEqualTo: widget.userId)
        .limit(1)
        .get();

    wallet = walletDoc.docs.isNotEmpty
        ? walletDoc.docs.first.data()
        : {"availableBalance": 0.0, "lockedBalance": 0.0};

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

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
                  _heroCard(currency),
                  const SizedBox(height: 20),
                  _gridSection(currency),
                ],
              ),
            ),
    );
  }

  // ---------------- HERO CARD ----------------

  Widget _heroCard(NumberFormat currency) {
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

          // ⭐ Correct portfolio value from repository
          Text(
            currency.format(portfolio["total"]),
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.tealAccent,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "Total Returns: ${currency.format(portfolio["returns"])}",
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ---------------- GRID SECTION ----------------

  Widget _gridSection(NumberFormat currency) {
    return Column(
      children: [
        _walletCard(currency),
        const SizedBox(height: 20),
        _returnsCard(),
        const SizedBox(height: 20),
        _loanEligibilityCard(currency),
      ],
    );
  }

  // ---------------- CARDS ----------------

  Widget _walletCard(NumberFormat currency) {
    final available = (wallet["availableBalance"] ?? 0).toDouble();
    final locked = (wallet["lockedBalance"] ?? 0).toDouble();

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
            "Available: ${currency.format(available)}",
            style: const TextStyle(fontSize: 24, color: Colors.tealAccent),
          ),
          Text(
            "Locked: ${currency.format(locked)}",
            style: const TextStyle(fontSize: 16, color: Colors.white70),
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
            "APY: ${portfolio["apy"].toStringAsFixed(2)}%",
            style: const TextStyle(fontSize: 24, color: Colors.tealAccent),
          ),
          Text(
            "Monthly Return: \$${portfolio["monthlyReturn"].toStringAsFixed(2)}",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _loanEligibilityCard(NumberFormat currency) {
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
            "Eligible Amount: ${currency.format(portfolio["maxLoanEligible"] ?? 0)}",
            style: const TextStyle(fontSize: 24, color: Colors.tealAccent),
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
