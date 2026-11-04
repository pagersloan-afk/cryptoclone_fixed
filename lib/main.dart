import 'package:ecommerce_app/presentation/auth/signup/signup_page.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/investor_portfolio_screen.dart';
import 'package:ecommerce_app/presentation/landing/screen/about.dart';
import 'package:ecommerce_app/presentation/landing/screen/auto_loans.dart';
import 'package:ecommerce_app/presentation/landing/screen/business.dart';
import 'package:ecommerce_app/presentation/landing/screen/checking.dart';
import 'package:ecommerce_app/presentation/landing/screen/commercial.dart';
import 'package:ecommerce_app/presentation/landing/screen/contact.dart';
import 'package:ecommerce_app/presentation/landing/screen/corporate_banking.dart';
import 'package:ecommerce_app/presentation/landing/screen/dscr_rental.dart';
import 'package:ecommerce_app/presentation/landing/screen/entertainment_film.dart';
import 'package:ecommerce_app/presentation/landing/screen/fix_and_flip.dart';
import 'package:ecommerce_app/presentation/landing/screen/home_loans.dart';
import 'package:ecommerce_app/presentation/landing/screen/index.dart';
import 'package:ecommerce_app/presentation/landing/screen/investing.dart';
import 'package:ecommerce_app/presentation/landing/screen/investor_benefits.dart';
import 'package:ecommerce_app/presentation/landing/screen/legal.dart';
import 'package:ecommerce_app/presentation/landing/screen/loan_form.dart';
import 'package:ecommerce_app/presentation/landing/screen/mutual_fund.dart';
import 'package:ecommerce_app/presentation/landing/screen/mortgage_tools.dart';
import 'package:ecommerce_app/presentation/landing/screen/mutual_fund_application.dart';
import 'package:ecommerce_app/presentation/landing/screen/new_construction.dart';
import 'package:ecommerce_app/presentation/landing/screen/personal_loans.dart';
import 'package:ecommerce_app/presentation/landing/screen/premier.dart';
import 'package:ecommerce_app/presentation/landing/screen/press.dart';
import 'package:ecommerce_app/presentation/landing/screen/recent_deals.dart';
import 'package:ecommerce_app/presentation/landing/screen/savings.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/investor_dashboard_page.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'presentation/splash/bloc/splash_cubit.dart';
import 'presentation/splash/pages/splash.dart';
import 'presentation/auth/pages/signin.dart';
import 'presentation/home/pages/home.dart';
import 'presentation/admin/admin_login.dart';
import 'presentation/admin/screens/admin_dashboard.dart';
import 'presentation/wallet/pages/unified_activity_screen.dart';
import 'screen/welcome_screen.dart';

import 'package:url_strategy/url_strategy.dart';

// ⭐ Firebase Core
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// ⭐ Supabase
import 'package:supabase_flutter/supabase_flutter.dart';

// ⭐ GetIt DI
import 'service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ⭐ Initialize Firebase FIRST
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ⭐ Initialize Supabase BEFORE runApp()
  await Supabase.initialize(
    url: 'https://rghklmwxkxzznndiefgs.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJnaGtsbXd4a3h6em5uZGllZmdzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODY0NDIyNjYsImV4cCI6MjEwMjAxODI2Nn0.Mq7Rue-PwrEhx4XXEybFClTNcIJy-32oQCJEMNT2Bks',
  );

  // ⭐ Initialize GetIt BEFORE runApp()
  await initializeDependencies();

  if (kIsWeb) {
    setPathUrlStrategy(); // clean URLs
  } else {
    Stripe.publishableKey =
        'pk_test_51SLgbsFbn4ZuXCmnhIqIRTubcyWXv73YeUONFpbtB3CS9YTaivm6jr9DKN9v6Dk9SYkBj4y8ri5cOb0ODpdu3zli00PS5oy50D';
    Stripe.merchantIdentifier = 'merchant.com.yourapp';
    await Stripe.instance.applySettings();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    String initialRoute;

    if (kIsWeb) {
      final path = Uri.base.path;
      initialRoute = (path == '/' || path.isEmpty) ? '/landing' : path;
    } else {
      initialRoute = '/landing';
    }

    return BlocProvider(
      create: (_) => SplashCubit()..appStarted(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'IGEG Vault',

        theme: ThemeData.dark().copyWith(
          textTheme: ThemeData.dark().textTheme.copyWith(
            bodyLarge: const TextStyle(fontFamily: 'Inter', fontSize: 16),
            bodyMedium: const TextStyle(fontFamily: 'Inter', fontSize: 14),
            bodySmall: const TextStyle(fontFamily: 'Inter', fontSize: 12),
            titleLarge: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
            titleMedium: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            titleSmall: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        initialRoute: initialRoute,

        onGenerateRoute: (settings) {
          if (!kIsWeb && settings.name == '/landing') {
            return MaterialPageRoute(builder: (_) => const SplashScreen());
          }
          return null;
        },

        routes: {
          '/landing': (_) => const LandingPage(),
          '/welcome': (_) => const WelcomeScreen(),
          '/signup': (_) => const SignupPage(),
          '/signin': (_) => const SigninPage(),
          '/home': (_) => const HomePage(),
          '/main': (_) => const HomePage(),

          '/activity': (_) {
            final user = FirebaseAuth.instance.currentUser;
            final uid = user?.uid ?? '';
            return UnifiedActivityScreen(userId: uid);
          },

          '/admin-login': (_) => const AdminLoginPage(),
          '/admin-dashboard': (_) => const AdminDashboard(),

          '/portfolio': (_) {
            final user = FirebaseAuth.instance.currentUser;
            final uid = user?.uid ?? '';
            return InvestorPortfolioScreen(investorId: uid);
          },

          '/mutual-funds': (_) => const MutualFundsPage(),
          '/mutual-fund': (_) => const MutualFundForm(),

          '/about': (_) => const AboutPage(),
          '/auto-loans': (_) => const AutoLoansPage(),
          '/commercial': (_) => const CommercialPage(),
          '/contact': (_) => const ContactPage(),
          '/investor-benefits': (_) => const InvestorBenefitsPage(),

          '/apply': (_) => const LoanApplicationPortal(),

          '/recent-deals': (_) => const RecentDealsPage(),
          '/dscr-rental': (_) => const DscrRentalPage(),
          '/fix-and-flip': (_) => const FixAndFlipPage(),
          '/home-loans': (_) => const HomeLoansPage(),
          '/mortgage-tools': (_) => const MortgageToolsPage(),
          '/new-construction': (_) => const NewConstructionPage(),
          '/personal-loans': (_) => const PersonalLoansPage(),

          '/legal': (_) => const LegalPage(),
          '/security': (_) => const LegalPage(),

          '/investing': (_) => const InvestingWealthPage(),
          '/business': (_) => const BusinessPage(),
          '/corporate-banking': (_) => const CorporateBankingPage(),

          '/checking': (_) => const CheckingPage(),
          '/savings': (_) => const SavingsPage(),
          '/premier': (_) => const PremierPage(),

          '/press': (_) => PressPage(),
          '/entertainment': (_) => const EntertainmentFilmPage(),

          '/investor-dashboard': (_) {
            final user = FirebaseAuth.instance.currentUser;
            final uid = user?.uid ?? '';
            return InvestorDashboardPage(userId: uid);
          },
        },
      ),
    );
  }
}
