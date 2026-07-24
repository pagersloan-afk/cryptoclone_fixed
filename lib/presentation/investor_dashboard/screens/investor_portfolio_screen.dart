import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../repository/investor_portfolio_repository.dart';

class InvestorPortfolioScreen extends StatefulWidget {
  final String investorId;

  const InvestorPortfolioScreen({super.key, required this.investorId});

  @override
  State<InvestorPortfolioScreen> createState() =>
      _InvestorPortfolioScreenState();
}

class _InvestorPortfolioScreenState extends State<InvestorPortfolioScreen> {
  bool loading = true;
  late Map<String, dynamic> portfolio;

  final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = InvestorPortfolioRepository();
    portfolio = await repo.load(widget.investorId);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Investor Portfolio"),
        backgroundColor: Colors.transparent,
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.tealAccent),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 700, // ⭐ Copilot-style centered width
                ),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _summaryCard(),
                    const SizedBox(height: 20),
                    _assetBreakdown(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Portfolio Balance",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          const SizedBox(height: 12),
          Text(
            currency.format(portfolio["total"]),
            style: const TextStyle(
              color: Colors.tealAccent,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Average Yield: ${portfolio["averageYield"].toStringAsFixed(2)}%",
            style: const TextStyle(color: Colors.white70),
          ),

          Text(
            "Total Returns: ${currency.format(portfolio["returns"])}",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _assetBreakdown() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Asset Breakdown",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          const SizedBox(height: 16),
          Text(
            "Total Invested: ${currency.format(portfolio["investments"])}",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Total Returns: ${currency.format(portfolio["returns"])}",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  BoxDecoration _card() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.15),
          blurRadius: 30,
          spreadRadius: 1,
          offset: const Offset(0, 10),
        ),
      ],
      border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
    );
  }
}
