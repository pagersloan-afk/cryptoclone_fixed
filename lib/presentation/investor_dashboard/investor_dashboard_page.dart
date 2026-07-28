import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_cubit.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_state.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/repository/investor_repository.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/layout/dashboard_shell.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/layout/dashboard_header.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/layout/dashboard_stats_row.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/layout/dashboard_portfolio_row.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/layout/dashboard_activity_row.dart';

class InvestorDashboardPage extends StatelessWidget {
  final String userId;
  const InvestorDashboardPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return BlocProvider(
      create: (_) => InvestorDashboardCubit(InvestorRepository())..load(userId),
      child: BlocBuilder<InvestorDashboardCubit, InvestorDashboardState>(
        builder: (context, state) {
          if (state is InvestorDashboardLoading) {
            return const Scaffold(
              backgroundColor: Color(0xFF050A1A),
              body: Center(
                child: CircularProgressIndicator(color: Colors.tealAccent),
              ),
            );
          }

          if (state is InvestorDashboardError) {
            return Scaffold(
              backgroundColor: const Color(0xFF050A1A),
              body: Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ),
            );
          }

          if (state is! InvestorDashboardLoaded) {
            return const Scaffold(
              backgroundColor: Color(0xFF050A1A),
              body: SizedBox(),
            );
          }

          final user = state.user;
          final investor = state.investor;
          final investments = state.investments;
          final transactions = state.transactions;

          return InvestorDashboardShell(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              switchInCurve: Curves.easeOutCubic,
              child: _AnimatedDashboardContent(
                key: ValueKey(userId),
                user: user,
                investor: investor,
                investments: investments,
                transactions: transactions,
                isMobile: isMobile,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ------------------------------------------------------------
/// Animated Dashboard Content (staggered fade + slide)
/// ------------------------------------------------------------
class _AnimatedDashboardContent extends StatelessWidget {
  final Map<String, dynamic> user;
  final Map<String, dynamic> investor;
  final List<dynamic> investments;
  final List<dynamic> transactions;
  final bool isMobile;

  const _AnimatedDashboardContent({
    super.key,
    required this.user,
    required this.investor,
    required this.investments,
    required this.transactions,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 40 * (1 - value)), // soft slide-up
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fadeSlide(
            delay: 0,
            child: DashboardHeader(user: user, isMobile: isMobile),
          ),

          const SizedBox(height: 30),

          _fadeSlide(
            delay: 100,
            child: DashboardStatsRow(
              investor: investor,
              isMobile: isMobile,
              investments: investments, // ⭐ REQUIRED
            ),
          ),

          const SizedBox(height: 30),

          _fadeSlide(
            delay: 200,
            child: DashboardPortfolioRow(
              investor: investor,
              isMobile: isMobile,
            ),
          ),

          const SizedBox(height: 30),

          _fadeSlide(
            delay: 300,
            child: DashboardActivityRow(
              investments: investments,
              transactions: transactions,
              isMobile: isMobile,
              investor: investor, // ⭐ REQUIRED FIX
            ),
          ),
        ],
      ),
    );
  }

  /// ------------------------------------------------------------
  /// Soft staggered fade + slide animation for each section
  /// ------------------------------------------------------------
  Widget _fadeSlide({required int delay, required Widget child}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 600 + delay),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
    );
  }
}
