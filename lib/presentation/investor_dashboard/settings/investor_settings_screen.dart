import 'package:flutter/material.dart';

class AccountSettingsPage extends StatelessWidget {
  final Map<String, dynamic> user;
  final Map<String, dynamic> investor;

  const AccountSettingsPage({
    super.key,
    required this.user,
    required this.investor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF050A1A),
        elevation: 0,
        title: const Text(
          "Account Settings",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _section("Profile", [
            _settingsTile("Full Name", user["fullName"]),
            _settingsTile("Email", user["email"]),
            _settingsTile("Tier", investor["tier"]),
          ]),
          const SizedBox(height: 30),
          _section("Security", [
            _settingsTile("Password", "********"),
            _settingsTile("2FA", "Enabled"),
          ]),
          const SizedBox(height: 30),
          _section("Preferences", [
            _settingsTile("Currency", "USD"),
            _settingsTile("Notifications", "Enabled"),
          ]),
        ],
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _settingsTile(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
