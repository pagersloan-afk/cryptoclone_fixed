import 'package:flutter_bloc/flutter_bloc.dart';

import '../repository/investor_repository.dart';
import '../repository/investor_portfolio_repository.dart';
import 'investor_dashboard_state.dart';

class InvestorDashboardCubit extends Cubit<InvestorDashboardState> {
  final InvestorRepository repo;

  InvestorDashboardCubit(this.repo) : super(InvestorDashboardLoading());

  Future<void> load(String uid) async {
    emit(InvestorDashboardLoading());

    try {
      final user = await repo.fetchUser(uid);
      final investorBase = await repo.fetchInvestor(uid);
      final wallet = await repo.fetchWallet(uid);
      final investments = await repo.fetchInvestments(uid);
      final transactions = await repo.fetchTransactions(uid);

      final portfolioRepo = InvestorPortfolioRepository();
      final portfolio = await portfolioRepo.load(uid);

      final investor = {...investorBase, ...portfolio};

      // ⭐ Read KYC status (for sidebar badge only)
      final kycStatus = investorBase["kyc"]?["status"] ?? "not_verified";

      emit(
        InvestorDashboardLoaded(
          user: user,
          investor: investor,
          wallet: wallet,
          investments: investments,
          transactions: transactions,
          kycStatus: kycStatus, // ⭐ NEW
        ),
      );
    } catch (e) {
      emit(InvestorDashboardError(e.toString()));
    }
  }
}
