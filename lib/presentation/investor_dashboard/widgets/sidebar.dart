import 'package:flutter/material.dart';

class InvestorSidebar extends StatelessWidget {
  final Function(String route) onNavigate;

  const InvestorSidebar({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(4, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          _header(),
          const SizedBox(height: 20),
          _menuItem(Icons.dashboard, "Overview", "overview"),
          _menuItem(Icons.account_balance_wallet, "Wallets", "wallets"),
          _menuItem(Icons.trending_up, "Investments", "investments"),
          _menuItem(Icons.percent, "Returns & Yield", "returns"),
          _menuItem(Icons.credit_score, "Loan Eligibility", "loan"),
          _menuItem(Icons.swap_horiz, "Transactions", "transactions"),
          _menuItem(Icons.analytics, "Analytics", "analytics"),
          _menuItem(Icons.support_agent, "Support", "support"),
          const Spacer(),
          _menuItem(Icons.settings, "Settings", "settings"),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: const [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white12,
            child: Icon(Icons.person, size: 40, color: Colors.tealAccent),
          ),
          SizedBox(height: 12),
          Text(
            "GiftPay Investor",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Premium Tier",
            style: TextStyle(color: Colors.white54, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, String route) {
    return InkWell(
      onTap: () => onNavigate(route),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        child: Row(
          children: [
            Icon(icon, color: Colors.tealAccent, size: 22),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
