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
      // ⭐ Fetch Users collection (with uid injected)
      final user = await repo.fetchUser(uid);

      // ⭐ Fetch Investors collection (basic metrics)
      final investorBase = await repo.fetchInvestor(uid);

      // ⭐ Fetch Wallets collection
      final wallet = await repo.fetchWallet(uid);

      // ⭐ Fetch Investments collection
      final investments = await repo.fetchInvestments(uid);

      // ⭐ Fetch Transactions collection
      final transactions = await repo.fetchTransactions(uid);

      // ⭐ Fetch FULL PORTFOLIO DATA (correct totals)
      final portfolioRepo = InvestorPortfolioRepository();
      final portfolio = await portfolioRepo.load(uid);

      // ⭐ Merge portfolio totals into investor map
      final investor = {...investorBase, ...portfolio};

      // ⭐ Emit fully populated state
      emit(
        InvestorDashboardLoaded(
          user: user,
          investor: investor,
          wallet: wallet,
          investments: investments,
          transactions: transactions,
        ),
      );
    } catch (e) {
      emit(InvestorDashboardError(e.toString()));
    }
  }
}
