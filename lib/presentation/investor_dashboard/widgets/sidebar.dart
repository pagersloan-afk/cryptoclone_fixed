// lib\presentation\investor_dashboard\widgets\sidebar.dart
import 'package:ecommerce_app/common/helper/navigator/app_navigator.dart';
import 'package:ecommerce_app/presentation/auth/pages/signin.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/kyc/investor_kyc_center.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/settings/investor_settings_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:intl/intl.dart';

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
  bool _hovering = false;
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

                    // ⭐ NEW — Investor Benefits
                    _menuItem(
                      Icons.workspace_premium,
                      "Investor Benefits",
                      "benefits",
                    ),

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

    // ⭐ Reduce font size ONLY for long labels
    final double effectiveFontSize = label == "Investor Benefits" ? 13 : 14;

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

                  // ⭐ FIXED — no overflow
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: isActive ? Colors.tealAccent : Colors.white,
                        fontSize: effectiveFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis, // safety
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

  // ⭐ INTERACTIVE PROFILE CARD (Fintech KYC behavior)
  Widget _profileCard() {
    final firstName = widget.user["firstName"];
    final lastName = widget.user["lastName"];
    final fullName = widget.user["fullName"];

    final name =
        fullName ??
        (firstName != null && lastName != null
            ? "$firstName $lastName"
            : firstName ?? "Investor");

    final photoUrl = widget.user["photoUrl"];
    final portfolioValue = (widget.investor["portfolioValue"] ?? 0).toDouble();

    // ⭐ FIXED — Correct Firestore KYC path
    final kycStatus = widget.investor["kyc"]?["status"] ?? "not_verified";

    String kycLabel;
    Color kycColor;

    switch (kycStatus) {
      case "verified":
        kycLabel = "Verified";
        kycColor = Colors.greenAccent;
        break;
      case "pending":
        kycLabel = "Pending Verification";
        kycColor = Colors.orangeAccent;
        break;
      case "rejected":
        kycLabel = "Verification Failed";
        kycColor = Colors.redAccent;
        break;
      default:
        kycLabel = "Not Verified";
        kycColor = Colors.redAccent;
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: _hovering
            ? (Matrix4.identity()..scale(1.03))
            : Matrix4.identity(),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),

          // ⭐ TAP → KYC CENTER
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => InvestorKycCenter(investor: widget.investor),
              ),
            );
          },

          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ⭐ AVATAR (LEFT)
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white12,
                  backgroundImage: photoUrl != null
                      ? NetworkImage(photoUrl)
                      : null,
                  child: photoUrl == null
                      ? const Icon(
                          Icons.person,
                          size: 28,
                          color: Colors.tealAccent,
                        )
                      : null,
                ),

                const SizedBox(width: 14),

                // ⭐ RIGHT SIDE CONTENT (STACKED)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ⭐ KYC BADGE (TOP)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: kycColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          kycLabel,
                          style: TextStyle(
                            color: kycColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // ⭐ NAME
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 4),

                      // ⭐ INVESTOR TYPE
                      const Text(
                        "Investor",
                        style: TextStyle(color: Colors.white54, fontSize: 11),
                      ),

                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ⭐ PORTFOLIO VALUE CARD (Firestore powered + USD)
  Widget _portfolioValueCard() {
    // Use the same currency formatter as PortfolioPerformanceCard
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    // Read from Investors collection (correct source of truth)
    final double portfolioValue = (widget.investor["portfolioValue"] ?? 0)
        .toDouble();

    final double totalGrowth = (widget.investor["totalGrowth"] ?? 0).toDouble();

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

          // ⭐ Correct USD formatting
          Text(
            currency.format(portfolioValue),
            style: const TextStyle(
              color: Colors.tealAccent,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          // ⭐ Growth percentage (same logic as dashboard)
          Text(
            "${totalGrowth.toStringAsFixed(2)}% vs last month",
            style: TextStyle(
              color: totalGrowth >= 0 ? Colors.greenAccent : Colors.redAccent,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  void _openProfileEditor(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0A0F29),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: _ProfileEditor(user: widget.user, investor: widget.investor),
        );
      },
    );
  }
}

class _ProfileEditor extends StatefulWidget {
  final Map<String, dynamic> user;
  final Map<String, dynamic> investor;

  const _ProfileEditor({required this.user, required this.investor});

  @override
  State<_ProfileEditor> createState() => _ProfileEditorState();
}

class _ProfileEditorState extends State<_ProfileEditor> {
  late TextEditingController nameCtrl;
  late TextEditingController tierCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(
      text:
          widget.user["fullName"] ??
          "${widget.user["firstName"] ?? ""} ${widget.user["lastName"] ?? ""}",
    );
    tierCtrl = TextEditingController(
      text: widget.investor["tier"] ?? "Premium Investor",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Edit Profile",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),

          _inputField("Full Name", nameCtrl),
          const SizedBox(height: 16),

          _inputField("Investor Tier", tierCtrl),
          const SizedBox(height: 16),

          _uploadPhotoButton(),
          const SizedBox(height: 16),

          // ⭐ NEW — Open Account Settings Button
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AccountSettingsPage(
                    user: widget.user,
                    investor: widget.investor,
                  ),
                ),
              );
            },
            child: const Text(
              "Open Account Settings",
              style: TextStyle(
                color: Colors.tealAccent,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Save Changes",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(String label, TextEditingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withOpacity(0.08),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  Widget _uploadPhotoButton() {
    return TextButton.icon(
      onPressed: () {
        // Supabase upload logic will be added here
      },
      icon: const Icon(Icons.camera_alt, color: Colors.tealAccent),
      label: const Text(
        "Upload Profile Photo",
        style: TextStyle(color: Colors.tealAccent),
      ),
    );
  }

  void _saveProfile() {
    // TODO: Save to Firestore
    Navigator.pop(context);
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
