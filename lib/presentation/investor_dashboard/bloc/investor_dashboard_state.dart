abstract class InvestorDashboardState {}

class InvestorDashboardLoading extends InvestorDashboardState {}

class InvestorDashboardError extends InvestorDashboardState {
  final String message;
  InvestorDashboardError(this.message);
}

class InvestorDashboardLoaded extends InvestorDashboardState {
  final Map<String, dynamic> user;
  final Map<String, dynamic> investor;
  final Map<String, dynamic> wallet;
  final List<Map<String, dynamic>> investments;
  final List<Map<String, dynamic>> transactions;

  final String kycStatus; // ⭐ NEW

  InvestorDashboardLoaded({
    required this.user,
    required this.investor,
    required this.wallet,
    required this.investments,
    required this.transactions,
    required this.kycStatus,
  });
}
