import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../bloc/splash_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _navigated = false;

  void _navigate(String route) {
    if (_navigated) return; // Prevent double navigation
    _navigated = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacementNamed(context, route);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is Authenticated) {
          _navigate('/home');
        } else if (state is UnAuthenticated) {
          // Web → landing page | Mobile → welcome page
          _navigate(kIsWeb ? '/landing' : '/welcome');
        } else if (state is SplashError) {
          _navigate('/welcome');
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🔰 App Logo
              Image.asset(
                'assets/images/app_logo.png',
                width: 120,
                height: 120,
              ),
              const SizedBox(height: 10),

              const Text(
                'We Fund Deals. We Create Wealth. We Move Markets.',
                textAlign: TextAlign.center, // ⭐ Centers the entire tagline
                style: TextStyle(
                  color: Color(0xFF00FFB0),
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
