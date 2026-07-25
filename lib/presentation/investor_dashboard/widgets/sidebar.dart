// lib\presentation\investor_dashboard\widgets\sidebar.dart
import 'package:ecommerce_app/common/helper/navigator/app_navigator.dart';
import 'package:ecommerce_app/presentation/auth/pages/signin.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class InvestorSidebar extends StatefulWidget {
  final Function(String route) onNavigate;

  final Map<String, dynamic> user; // Users collection
  final Map<String, dynamic> investor; // Investors collection
  final Map<String, dynamic> wallet; // Wallets collection

  const InvestorSidebar({
    super.key,
    required this.onNavigate,
    required this.user,
    required this.investor,
    required this.wallet,
  });

  @override
  State<InvestorSidebar> createState() => _InvestorSidebarState();
}

class _InvestorSidebarState extends State<InvestorSidebar> {
  String activeRoute = "overview";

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
      child: ScrollConfiguration(
        behavior: _NoGlowBehavior(),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _brandHeader(),
              const SizedBox(height: 30),

              // Menu container
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.08)),
                ),
                child: Column(
                  children: [
                    _menuItem(Icons.dashboard, "Overview", "overview"),
                    _menuItem(
                      Icons.account_balance_wallet,
                      "Wallets",
                      "wallets",
                    ),
                    _menuItem(Icons.trending_up, "Investments", "investments"),
                    _menuItem(Icons.folder_special, "Portfolio", "portfolio"),
                    _menuItem(Icons.percent, "Returns & Yield", "returns"),
                    _menuItem(Icons.credit_score, "Loan Eligibility", "loan"),
                    _menuItem(Icons.swap_horiz, "Transactions", "transactions"),
                    _menuItem(Icons.analytics, "Analytics", "analytics"),
                    _menuItem(Icons.support_agent, "Support", "support"),
                    const SizedBox(height: 20),
                    _menuItem(Icons.settings, "Settings", "settings"),

                    const Divider(color: Colors.white24, height: 30),

                    // ⭐ Logout item
                    _logoutItem(),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              _profileCard(),
              const SizedBox(height: 20),
              _portfolioValueCard(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ⭐ BRAND HEADER (Logo + Name)
  Widget _brandHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.savings, color: Colors.tealAccent, size: 32),
          const SizedBox(width: 12),
          const Text(
            "IGEG Vault",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // ⭐ Animated Menu Item
  Widget _menuItem(IconData icon, String label, String route) {
    final bool isActive = activeRoute == route;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: isActive ? 1.08 : 1.0),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: InkWell(
            onTap: () {
              setState(() => activeRoute = route);
              widget.onNavigate(route);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
              decoration: BoxDecoration(
                color: isActive
                    ? Colors.white.withOpacity(0.06)
                    : Colors.transparent,
                border: isActive
                    ? Border(
                        left: BorderSide(color: Colors.tealAccent, width: 4),
                      )
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    color: isActive ? Colors.tealAccent : Colors.white70,
                    size: 22,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    label,
                    style: TextStyle(
                      color: isActive ? Colors.tealAccent : Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ⭐ LOGOUT ITEM WITH CONFIRMATION
  Widget _logoutItem() {
    return InkWell(
      onTap: () async {
        final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF0A0F29),
            title: const Text(
              "Confirm Logout",
              style: TextStyle(color: Colors.white),
            ),
            content: const Text(
              "Are you sure you want to log out?",
              style: TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text(
                  "Cancel",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text("Logout"),
              ),
            ],
          ),
        );

        if (confirm == true) {
          await FirebaseAuth.instance.signOut();
          AppNavigator.pushAndRemove(context, const SigninPage());
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        child: Row(
          children: const [
            Icon(Icons.logout, color: Colors.redAccent, size: 22),
            SizedBox(width: 16),
            Text(
              "Logout",
              style: TextStyle(
                color: Colors.redAccent,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ⭐ PROFILE CARD (Avatar + Name + Tier — Firestore powered)
  Widget _profileCard() {
    // Read from Users collection
    final firstName = widget.user["firstName"];
    final lastName = widget.user["lastName"];
    final fullName = widget.user["fullName"];

    final name =
        fullName ??
        (firstName != null && lastName != null
            ? "$firstName $lastName"
            : firstName ?? "Investor");

    final tier = widget.investor["tier"] ?? "Premium Investor";
    final photoUrl = widget.user["photoUrl"];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          // Avatar (Firestore)
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white12,
            backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
            child: photoUrl == null
                ? const Icon(Icons.person, size: 22, color: Colors.tealAccent)
                : null,
          ),

          const SizedBox(width: 14),

          // Name + Tier
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                tier,
                style: const TextStyle(color: Colors.white54, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ⭐ PORTFOLIO VALUE CARD (Firestore powered + USD)
  Widget _portfolioValueCard() {
    final totalValue = widget.wallet["totalPortfolioValue"] ?? 0.0;
    final growth = widget.wallet["growthPercent"] ?? 0.0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Total Portfolio Value",
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 8),

          // ⭐ USD formatting
          Text(
            "\$${totalValue.toStringAsFixed(2)}",
            style: const TextStyle(
              color: Colors.tealAccent,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          // ⭐ Dynamic growth percentage
          Text(
            "${growth.toStringAsFixed(2)}% vs last month",
            style: TextStyle(
              color: growth >= 0 ? Colors.greenAccent : Colors.redAccent,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

// ⭐ Removes Scroll Glow for Luxury UI
class _NoGlowBehavior extends ScrollBehavior {
  @override
  Widget buildViewportChrome(
    BuildContext context,
    Widget child,
    AxisDirection axisDirection,
  ) {
    return child;
  }
}
