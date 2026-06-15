import 'package:flutter/material.dart';

class LoginPromoSection extends StatelessWidget {
  const LoginPromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return Center(
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 1400), // ✅ same as nav
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 12 : 16,
          vertical: isMobile ? 24 : 32,
        ),
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 243, 241, 241), // ✅ background band
        ),
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _loginPanel(context, isMobile),
                  const SizedBox(height: 24),
                  _promoCard(context, isMobile),
                  const SizedBox(height: 24),
                  _loanProductsPromoCard(
                    context,
                    isMobile,
                  ), // 👈 ADD THIS const SizedBox(height: 24),
                  _phonePreview(isMobile),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 1, child: _loginPanel(context, isMobile)),

                  const SizedBox(width: 32),

                  // ⭐ CENTER COLUMN WITH TWO CARDS
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        _promoCard(context, isMobile),
                        const SizedBox(height: 24),
                        _loanProductsPromoCard(context, isMobile), // ⭐ NEW CARD
                      ],
                    ),
                  ),

                  const SizedBox(width: 32),

                  Expanded(flex: 1, child: _phonePreview(isMobile)),
                ],
              ),
      ),
    );
  }

  // 👉 Loan Products Promo Card (goes under the investing promo card)
  Widget _loanProductsPromoCard(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Loans designed to help you move forward",
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.bold,
              fontSize: isMobile ? 16 : 18,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Explore personal, auto, business, and home loan options tailored to your goals.",
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: isMobile ? 13 : 14,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16),

          // 👉 CTA Button
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/apply',
              ); // ← matches your other CTAs
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB31B1B),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 20,
                vertical: isMobile ? 10 : 12,
              ),
            ),
            child: Text(
              "Apply Now",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.bold,
                fontSize: isMobile ? 14 : 16,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good morning";
    } else if (hour < 17) {
      return "Good afternoon";
    } else {
      return "Good evening";
    }
  }

  // 👉 Left: Login Panel
  Widget _loginPanel(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _getGreeting(),
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.bold,
              fontSize: isMobile ? 16 : 18,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: "Username",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: "Password",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Checkbox(value: false, onChanged: (_) {}),
              Text(
                "Save username",
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: isMobile ? 12 : 14,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB31B1B),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 16 : 20,
                    vertical: isMobile ? 10 : 12,
                  ),
                ),
                child: Text(
                  "Sign On",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 14 : 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 16 : 20,
                    vertical: isMobile ? 10 : 12,
                  ),
                ),
                child: Text(
                  "Enroll",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 14 : 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _linkText("Forgot username or password?", isMobile),
              _linkText("Security Center", isMobile),
              _linkText("Privacy, Cookies, and Legal", isMobile),
            ],
          ),
        ],
      ),
    );
  }

  // 👉 Center: Promo Card
  Widget _promoCard(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Say hello to smarter investing",
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.bold,
              fontSize: isMobile ? 16 : 18,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Explore our portfolio options and choose the strategy that grows with you",
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: isMobile ? 13 : 14,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/welcome');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB31B1B),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 20,
                vertical: isMobile ? 10 : 12,
              ),
            ),
            child: Text(
              "Get started",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.bold,
                fontSize: isMobile ? 14 : 16,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 👉 Right: Phone Preview
  Widget _phonePreview(bool isMobile) {
    return Container(
      alignment: Alignment.center,
      child: Image.asset(
        'assets/images/igeg_app_ui.png',
        fit: BoxFit.contain,
        height: isMobile ? 280 : 400,
      ),
    );
  }

  // Helper for link texts
  Widget _linkText(String text, bool isMobile) {
    return TextButton(
      onPressed: () {},
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: isMobile ? 12 : 14,
          color: Colors.black,
        ),
      ),
    );
  }
}
