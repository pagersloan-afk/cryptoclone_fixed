import 'package:flutter/material.dart';
import 'investment_plan_model.dart';
import 'investment_creation_screen.dart';
import 'widgets/investment_plan_card.dart';

/// ---------------------------------------------------------------------------
/// INVESTMENTS OVERVIEW SCREEN
/// ---------------------------------------------------------------------------
/// This is the FIRST screen users see when they tap “Investments” in the
/// sidebar. It shows all 9 investment plans and does NOT depend on Firestore.
/// ---------------------------------------------------------------------------

class InvestmentOverviewScreen extends StatelessWidget {
  final String investorId;

  const InvestmentOverviewScreen({super.key, required this.investorId});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF050A1A),
        elevation: 0,
        title: const Text(
          "Investment Opportunities",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isMobile ? double.infinity : 1100,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Explore Investment Plans",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Choose a plan to learn more and start investing.",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 24),

                /// -----------------------------------------------------------------
                /// GRID OF INVESTMENT PLANS
                /// -----------------------------------------------------------------
                Expanded(
                  child: GridView.builder(
                    itemCount: InvestmentPlans.all.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isMobile ? 1 : 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: isMobile ? 1.4 : 1.35,
                    ),
                    itemBuilder: (context, index) {
                      final plan = InvestmentPlans.all[index];

                      return InvestmentPlanCard(
                        plan: plan,
                        onInvestNow: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => InvestmentCreationScreen(
                                investorId: investorId,
                                plan: plan,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
