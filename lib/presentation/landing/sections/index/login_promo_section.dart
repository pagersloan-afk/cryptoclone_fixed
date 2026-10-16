import 'package:ecommerce_app/presentation/auth/signup/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ecommerce_app/common/bloc/button/button_state.dart';
import 'package:ecommerce_app/common/bloc/button/button_state_cubit.dart';
import 'package:ecommerce_app/common/helper/navigator/app_navigator.dart';
import 'package:ecommerce_app/data/auth/models/user_signin_req.dart';
import 'package:ecommerce_app/domain/auth/usecases/signin.dart';
import 'package:ecommerce_app/presentation/home/pages/home.dart';
import 'package:ecommerce_app/presentation/admin/screens/admin_dashboard.dart';
import 'package:ecommerce_app/widgets/success_dialog.dart';

class LoginPromoSection extends StatefulWidget {
  const LoginPromoSection({super.key});

  @override
  State<LoginPromoSection> createState() => _LoginPromoSectionState();
}

class _LoginPromoSectionState extends State<LoginPromoSection> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ButtonStateCubit _buttonStateCubit = ButtonStateCubit();
  bool _saveEmail = false;
  static const String _savedEmailKey = 'last_login_email';

  @override
  void initState() {
    super.initState();
    _loadSavedEmail();
  }

  Future<void> _loadSavedEmail() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedEmail = prefs.getString(_savedEmailKey);
      if (!mounted) return;
      if (savedEmail != null && savedEmail.isNotEmpty) {
        setState(() {
          _emailController.text = savedEmail;
          _saveEmail = true;
        });
      }
    } catch (_) {
      // Login remains usable if local preference storage is unavailable.
    }
  }

  Future<void> _persistEmailPreference(String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_saveEmail) {
        await prefs.setString(_savedEmailKey, email);
      } else {
        await prefs.remove(_savedEmailKey);
      }
    } catch (_) {
      // Do not block sign-in if local preference storage fails.
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _buttonStateCubit.close();
    super.dispose();
  }

  Future<void> _handleLoginSuccess(BuildContext context) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      _showLoginError(context, 'Authentication failed.');
      return;
    }

    try {
      await user.getIdToken(true);
      final tokenResult = await user.getIdTokenResult();
      final isAdmin = tokenResult.claims?['admin'] == true;
      final doc = await FirebaseFirestore.instance
          .collection('Users')
          .doc(user.uid)
          .get();

      if (!doc.exists) {
        _showLoginError(context, 'User record not found.');
        return;
      }

      final data = doc.data();
      final firstname = data?['firstName'];
      if (firstname is! String || firstname.isEmpty) {
        _showLoginError(context, 'User profile incomplete.');
        return;
      }

      if (!mounted) return;
      showLoginSuccessDialog(context);
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        if (isAdmin) {
          AppNavigator.pushAndRemove(context, const AdminDashboard());
        } else if (data?['isInvestor'] == true) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/investor-dashboard',
            (route) => false,
          );
        } else {
          AppNavigator.pushAndRemove(context, HomePage(firstname: firstname));
        }
      });
    } catch (error) {
      if (mounted)
        _showLoginError(context, 'Unable to sign in. Please try again.');
    }
  }

  void _showLoginError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<void> _handleSignOn(BuildContext context) async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _showLoginError(context, 'Please enter your email and password.');
      return;
    }

    await _persistEmailPreference(email);

    final signinReq = UserSigninReq(email: email);
    signinReq.password = password;
    _buttonStateCubit.execute(usecase: SigninUseCase(), params: signinReq);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return BlocProvider<ButtonStateCubit>.value(
      value: _buttonStateCubit,
      child: BlocListener<ButtonStateCubit, ButtonState>(
        listener: (context, state) {
          if (state is ButtonFailureState) {
            _showLoginError(context, state.errorMessage);
          } else if (state is ButtonSuccessState) {
            _handleLoginSuccess(context);
          }
        },
        child: Center(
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
                      Builder(
                        builder: (loginContext) =>
                            _loginPanel(loginContext, isMobile),
                      ),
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
                      Expanded(
                        flex: 1,
                        child: Builder(
                          builder: (loginContext) =>
                              _loginPanel(loginContext, isMobile),
                        ),
                      ),

                      const SizedBox(width: 32),

                      // ⭐ CENTER COLUMN WITH TWO CARDS
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            _promoCard(context, isMobile),
                            const SizedBox(height: 24),
                            _loanProductsPromoCard(
                              context,
                              isMobile,
                            ), // ⭐ NEW CARD
                          ],
                        ),
                      ),

                      const SizedBox(width: 32),

                      Expanded(flex: 1, child: _phonePreview(isMobile)),
                    ],
                  ),
          ),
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
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: "Enter email",
              hintText: "Enter email",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _passwordController,
            obscureText: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _handleSignOn(context),
            decoration: const InputDecoration(
              labelText: "Password",
              hintText: "Enter password",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Checkbox(
                value: _saveEmail,
                onChanged: (value) async {
                  final shouldSave = value ?? false;
                  setState(() => _saveEmail = shouldSave);
                  if (!shouldSave) {
                    try {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.remove(_savedEmailKey);
                    } catch (_) {
                      // Ignore local storage errors; the login form still works.
                    }
                  } else {
                    final email = _emailController.text.trim();
                    if (email.isNotEmpty) {
                      await _persistEmailPreference(email);
                    }
                  }
                },
              ),
              Text(
                "Save email",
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
                onPressed: () => _handleSignOn(context),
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
                onPressed: () {
                  AppNavigator.push(context, const SignupPage());
                },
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
