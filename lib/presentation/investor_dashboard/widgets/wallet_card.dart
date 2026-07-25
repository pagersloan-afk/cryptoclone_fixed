import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WalletCard extends StatelessWidget {
  final Map<String, dynamic> wallet;

  /// NEW: callback for deposit button
  final VoidCallback onDepositTap;

  const WalletCard({
    super.key,
    required this.wallet,
    required this.onDepositTap,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final available = (wallet["availableBalance"] ?? 0).toDouble();
    final locked = (wallet["lockedBalance"] ?? 0).toDouble();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: _luxuryCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Wallet & Liquidity",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            "Available: ${currency.format(available)}",
            style: const TextStyle(
              fontSize: 22,
              color: Colors.tealAccent,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Locked: ${currency.format(locked)}",
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              /// ------------------------------------------------------------
              /// UPDATED: Deposit button now triggers deposit options modal
              /// ------------------------------------------------------------
              ElevatedButton(
                onPressed: onDepositTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: const Text("Deposit"),
              ),

              const SizedBox(width: 12),

              /// Withdraw button unchanged
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.tealAccent),
                  foregroundColor: Colors.tealAccent,
                ),
                child: const Text("Withdraw"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _luxuryCard() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.15),
          blurRadius: 30,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }
}
