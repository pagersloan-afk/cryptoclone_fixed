import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../repository/investor_repository.dart';
import 'investor_dashboard_state.dart';

class InvestorDashboardCubit extends Cubit<InvestorDashboardState> {
  final InvestorRepository repo;

  InvestorDashboardCubit(this.repo) : super(InvestorDashboardLoading());

  Future<void> load(String uid) async {
    emit(InvestorDashboardLoading());

    try {
      // ⭐ Fetch Users collection (real name, email, phone, etc.)
      final userDoc = await FirebaseFirestore.instance
          .collection("Users")
          .doc(uid)
          .get();

      final user = userDoc.data() ?? {};

      // ⭐ Fetch Investors collection (investment metrics)
      final investor = await repo.fetchInvestor(uid);

      // ⭐ Fetch Wallets collection (portfolio value)
      final wallet = await repo.fetchWallet(uid);

      // ⭐ Fetch Investments collection
      final investments = await repo.fetchInvestments(uid);

      // ⭐ Fetch Transactions collection
      final transactions = await repo.fetchTransactions(uid);

      // ⭐ Emit fully populated state
      emit(
        InvestorDashboardLoaded(
          user: user, // ⭐ FIXED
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
