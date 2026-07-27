import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_cubit.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/bloc/investor_dashboard_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'investments_screen.dart';

class InvestmentsScreenWrapper extends StatelessWidget {
  final String investorId;

  const InvestmentsScreenWrapper({super.key, required this.investorId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InvestorDashboardCubit, InvestorDashboardState>(
      builder: (context, state) {
        if (state is! InvestorDashboardLoaded) {
          return const Scaffold(
            backgroundColor: Color(0xFF050A1A),
            body: Center(
              child: CircularProgressIndicator(color: Colors.tealAccent),
            ),
          );
        }

        return InvestmentsScreen(investorId: investorId);
      },
    );
  }
}
