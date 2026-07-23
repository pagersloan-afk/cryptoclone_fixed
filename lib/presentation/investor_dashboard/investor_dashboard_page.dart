import 'package:ecommerce_app/presentation/investor_dashboard/screens/wallet/wallet_screen.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/asset_allocation_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/portfolio_performance_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_cubit.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_state.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/repository/investor_repository.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/widgets/sidebar.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/wallet_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/loan_eligibility_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/investments_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/transactions_card.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_invested_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/active_investments_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/total_returns_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/average_yield_card.dart';

class InvestorDashboardPage extends StatelessWidget {
  final String userId;

  const InvestorDashboardPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return BlocProvider(
      create: (_) => InvestorDashboardCubit(InvestorRepository())..load(userId),
      child: Scaffold(
        backgroundColor: const Color(0xFF050A1A),

        drawer: isMobile
            ? Drawer(
                child:
                    BlocBuilder<InvestorDashboardCubit, InvestorDashboardState>(
                      builder: (context, state) {
                        if (state is InvestorDashboardLoaded) {
                          return InvestorSidebar(
                            onNavigate: (_) {},
                            user: state.user, // ⭐ FIXED
                            investor: state.investor,
                            wallet: state.wallet,
                          );
                        }
                        return const SizedBox();
                      },
                    ),
              )
            : null,

        body: Row(
          children: [
            if (!isMobile)
              SizedBox(
                width: 240,
                child:
                    BlocBuilder<InvestorDashboardCubit, InvestorDashboardState>(
                      builder: (context, state) {
                        if (state is InvestorDashboardLoaded) {
                          return InvestorSidebar(
                            onNavigate: (_) {},
                            user: state.user, // ⭐ FIXED
                            investor: state.investor,
                            wallet: state.wallet,
                          );
                        }
                        return const SizedBox();
                      },
                    ),
              ),

            Expanded(
              child: BlocBuilder<InvestorDashboardCubit, InvestorDashboardState>(
                builder: (context, state) {
                  if (state is InvestorDashboardLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Colors.tealAccent,
                      ),
                    );
                  }

                  if (state is InvestorDashboardError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    );
                  }

                  if (state is InvestorDashboardLoaded) {
                    final wallet = state.wallet;
                    final investor = state.investor;
                    final user = state.user; // ⭐ NEW

                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1100),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // HEADER
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Welcome back, ${user["firstName"] ?? ""} 👋", // ⭐ FIXED
                                        style: TextStyle(
                                          fontSize: isMobile ? 18 : 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      const Text(
                                        "Here’s your investment overview and opportunities",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.message_outlined,
                                        color: Colors.white,
                                        size: 26,
                                      ),
                                      const SizedBox(width: 14),
                                      const Icon(
                                        Icons.notifications_none,
                                        color: Colors.white,
                                        size: 26,
                                      ),
                                      const SizedBox(width: 14),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const InvestorWalletScreen(),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.tealAccent,
                                          foregroundColor: Colors.black,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 18,
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                        child: const Text("Deposit Funds"),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              const SizedBox(height: 30),

                              // ROW 1 — Four Stat Cards
                              Row(
                                children: [
                                  Expanded(
                                    child: TotalInvestedCard(
                                      amount:
                                          (investor["totalInvested"] ?? 0.00)
                                              .toDouble(),
                                      growth:
                                          (investor["investedGrowth"] ?? 0.00)
                                              .toDouble(),
                                    ),
                                  ),
                                  const SizedBox(width: 16),

                                  Expanded(
                                    child: ActiveInvestmentsCard(
                                      count:
                                          (investor["activeInvestments"] ?? 0),
                                      newCount:
                                          (investor["newInvestments"] ?? 0),
                                    ),
                                  ),
                                  const SizedBox(width: 16),

                                  Expanded(
                                    child: TotalReturnsCard(
                                      amount: (investor["totalReturns"] ?? 0.00)
                                          .toDouble(),
                                      growth:
                                          (investor["returnsGrowth"] ?? 0.00)
                                              .toDouble(),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: AverageYieldCard(
                                      apy: (investor["averageYield"] ?? 0)
                                          .toDouble(),
                                      growth: (investor["yieldGrowth"] ?? 0)
                                          .toDouble(),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 30),

                              // ⭐ ROW 2 — Three Large Cards (GiftPay Style)
                              Row(
                                children: [
                                  Expanded(
                                    child: LoanEligibilityCard(
                                      investor: investor,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: PortfolioPerformanceCard(
                                      growthPercent:
                                          investor["portfolioGrowth"] ?? 0,
                                      totalValue:
                                          investor["portfolioValue"] ?? 0,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: AssetAllocationCard(
                                      allocation:
                                          investor["assetAllocation"] ?? {},
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),

                              // ROW 3 — Two Wide Cards
                              Row(
                                children: [
                                  Expanded(
                                    child: InvestmentsCard(
                                      investments: state.investments,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: TransactionsCard(
                                      transactions: state.transactions,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration get _luxuryCard => BoxDecoration(
    gradient: const LinearGradient(
      colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(18),
    boxShadow: [
      BoxShadow(
        color: Colors.tealAccent.withOpacity(0.22),
        blurRadius: 32,
        spreadRadius: 1,
        offset: const Offset(0, 10),
      ),
    ],
  );
}
