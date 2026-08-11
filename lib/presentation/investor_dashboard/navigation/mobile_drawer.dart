import 'package:ecommerce_app/presentation/investor_dashboard/investor_dashboard_page.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/investments/investment_overview_screen.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/investor_benefit/investor_beneifts_page.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/loan/loan_eligibility_details/loan_eligibility_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_cubit.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_state.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/screens/wallet/wallet_screen.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/investor_portfolio_screen.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/kyc/investor_kyc_center.dart';

import 'package:ecommerce_app/presentation/investor_dashboard/widgets/sidebar.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF0A0F29),
      child: BlocBuilder<InvestorDashboardCubit, InvestorDashboardState>(
        builder: (context, state) {
          if (state is! InvestorDashboardLoaded) {
            return const SizedBox();
          }

          return InvestorSidebar(
            user: state.user,
            investor: state.investor,
            wallet: state.wallet,

            // ⭐ Mobile navigation handler
            onNavigate: (route) {
              Navigator.pop(context); // close drawer

              switch (route) {
                case "overview":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          InvestorDashboardPage(userId: state.user["uid"]),
                    ),
                  );
                  break;

                case "wallets":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const InvestorWalletScreen(),
                    ),
                  );
                  break;

                case "portfolio":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => InvestorPortfolioScreen(
                        investorId: state.user["uid"],
                      ),
                    ),
                  );
                  break;

                case "loan":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LoanEligibilityDetailsScreen(
                        investor: state.investor,
                      ),
                    ),
                  );
                  break;

                case "investments":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => InvestmentOverviewScreen(
                        investorId: state.user["uid"],
                      ),
                    ),
                  );
                  break;

                // ⭐ NEW — KYC Center (mobile)
                case "kyc":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          InvestorKycCenter(investor: state.investor),
                    ),
                  );
                  break;

                // ⭐ Investor Benefits
                case "benefits":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const InvestorBenefitsMemberPage(),
                    ),
                  );
                  break;

                // ⭐ Disabled routes
                case "returns":
                case "transactions":
                case "analytics":
                case "support":
                case "settings":
                  break;
              }
            },
          );
        },
      ),
    );
  }
}
