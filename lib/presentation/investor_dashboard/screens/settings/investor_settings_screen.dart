import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class InvestorSettingsScreen extends StatelessWidget {
  final Map<String, dynamic> user;
  final Map<String, dynamic> investor;
  final Map<String, dynamic> wallet;

  const InvestorSettingsScreen({
    super.key,
    required this.user,
    required this.investor,
    required this.wallet,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isMobile ? double.infinity : 700,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ------------------------------------------------------------
                // PROFILE CARD
                // ------------------------------------------------------------
                _card(
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.white),
                    title: Text(
                      "${user["firstName"]} ${user["lastName"]}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      user["email"] ?? "",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
                _section("Investor Overview"),

                _settingItem(
                  "Investor Status",
                  trailing: Text(
                    investor["status"] ?? "Unverified",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),

                _settingItem(
                  "Loan Eligibility",
                  trailing: Text(
                    "${investor["loanEligibility"] ?? 0}%",
                    style: const TextStyle(color: Colors.tealAccent),
                  ),
                ),

                _settingItem(
                  "Eligible Loan Amount",
                  trailing: Text(
                    "\$${(investor["eligibleAmount"] ?? 0).toString()}",
                    style: const TextStyle(color: Colors.tealAccent),
                  ),
                ),

                const SizedBox(height: 30),
                _section("Wallet"),

                _settingItem(
                  "Available Balance",
                  trailing: Text(
                    "\$${wallet["availableBalance"] ?? 0}",
                    style: const TextStyle(color: Colors.white),
                  ),
                ),

                _settingItem(
                  "Locked Balance",
                  trailing: Text(
                    "\$${wallet["lockedBalance"] ?? 0}",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),

                _settingItem(
                  "Wallet ID",
                  trailing: Text(
                    user["uid"] ?? "",
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ),

                const SizedBox(height: 30),
                _section("Account"),

                _settingItem(
                  "Profile Information",
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white70,
                    size: 16,
                  ),
                  onTap: () {},
                ),

                _settingItem(
                  "Security",
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white70,
                    size: 16,
                  ),
                  onTap: () {},
                ),

                _settingItem(
                  "Notifications",
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white70,
                    size: 16,
                  ),
                  onTap: () {},
                ),

                const SizedBox(height: 30),
                _section("Danger Zone"),

                _card(
                  child: ListTile(
                    leading: const Icon(Icons.delete, color: Colors.red),
                    title: const Text(
                      "Delete Account",
                      style: TextStyle(color: Colors.red),
                    ),
                    onTap: () {},
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: ElevatedButton(
                    onPressed: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Sign Out"),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // SECTION HEADER
  // ------------------------------------------------------------
  Widget _section(String title) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  // ------------------------------------------------------------
  // SETTING ITEM
  // ------------------------------------------------------------
  Widget _settingItem(String title, {Widget? trailing, VoidCallback? onTap}) =>
      _card(
        child: ListTile(
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          trailing: trailing,
          onTap: onTap,
        ),
      );

  // ------------------------------------------------------------
  // CARD WRAPPER
  // ------------------------------------------------------------
  Widget _card({required Widget child}) => Container(
    margin: const EdgeInsets.symmetric(vertical: 6),
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: const Color(0xFF0A0F29),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: child,
  );
}
