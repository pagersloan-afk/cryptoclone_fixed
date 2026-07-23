import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/investor_repository.dart';
import 'investor_dashboard_state.dart';

class InvestorDashboardCubit extends Cubit<InvestorDashboardState> {
  final InvestorRepository repo;

  InvestorDashboardCubit(this.repo) : super(InvestorDashboardLoading());

  Future<void> load(String uid) async {
    emit(InvestorDashboardLoading());
    try {
      final investor = await repo.fetchInvestor(uid);
      final wallet = await repo.fetchWallet(uid);
      final investments = await repo.fetchInvestments(uid);
      final transactions = await repo.fetchTransactions(uid);

      emit(
        InvestorDashboardLoaded(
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
