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
    return BlocProvider(
      create: (_) => InvestorDashboardCubit(InvestorRepository())..load(userId),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Row(
          children: [
            // ⭐ Sidebar (fixed left)
            InvestorSidebar(onNavigate: (_) {}),

            // ⭐ Main Dashboard Content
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

                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1400),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ⭐ ROW 1 — Wallet Card Centered
                              Center(
                                child: SizedBox(
                                  width: 600,
                                  child: WalletCard(wallet: wallet),
                                ),
                              ),

                              const SizedBox(height: 40),

                              // ⭐ ROW 2 — Four Stat Cards (exact layout you want)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: TotalInvestedCard(
                                      amount: investor["totalInvested"] ?? 0,
                                      growth: investor["investedGrowth"] ?? 0,
                                    ),
                                  ),
                                  const SizedBox(width: 24),

                                  Expanded(
                                    child: ActiveInvestmentsCard(
                                      count: investor["activeInvestments"] ?? 0,
                                      newCount: investor["newInvestments"] ?? 0,
                                    ),
                                  ),
                                  const SizedBox(width: 24),

                                  Expanded(
                                    child: TotalReturnsCard(
                                      amount: investor["totalReturns"] ?? 0,
                                      growth: investor["returnsGrowth"] ?? 0,
                                    ),
                                  ),
                                  const SizedBox(width: 24),

                                  Expanded(
                                    child: AverageYieldCard(
                                      apy: investor["averageYield"] ?? 0,
                                      growth: investor["yieldGrowth"] ?? 0,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 40),

                              // ⭐ ROW 3 — Investments + Transactions + Loan Eligibility
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: InvestmentsCard(
                                      investments: state.investments,
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    child: TransactionsCard(
                                      transactions: state.transactions,
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    child: LoanEligibilityCard(
                                      investor: investor,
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
}
