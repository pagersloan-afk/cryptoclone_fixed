import 'package:cloud_firestore/cloud_firestore.dart';

class InvestorPortfolioRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  double _number(dynamic value) {
    if (value is num) return value.toDouble();
    if (value == null) return 0;
    return double.tryParse(
          value.toString().replaceAll(',', '').replaceAll('\$', '').trim(),
        ) ??
        0;
  }

  /// Portfolio figures are calculated from their proper sources:
  /// - Deposited, uninvested funds come from Wallets.availableBalance.
  /// - Invested principal comes from actual Investments documents.
  /// - Returns come from the Investors profile.
  ///
  /// A deposit is cash in the wallet, not an investment. It must never
  /// increase totalInvested unless an actual investment record is created.
  Future<Map<String, dynamic>> load(String investorId) async {
    final investorFuture =
        _firestore.collection('Investors').doc(investorId).get();

    final walletFuture = _firestore
        .collection('Wallets')
        .where('investorId', isEqualTo: investorId)
        .limit(1)
        .get();

    final investmentsFuture = _firestore
        .collection('Investments')
        .where('investorId', isEqualTo: investorId)
        .get();

    final results = await Future.wait([
      investorFuture,
      walletFuture,
      investmentsFuture,
    ]);

    final investorDoc =
        results[0] as DocumentSnapshot<Map<String, dynamic>>;
    final walletSnapshot =
        results[1] as QuerySnapshot<Map<String, dynamic>>;
    final investmentSnapshot =
        results[2] as QuerySnapshot<Map<String, dynamic>>;

    final investor = investorDoc.data() ?? <String, dynamic>{};
    final wallet = walletSnapshot.docs.isNotEmpty
        ? walletSnapshot.docs.first.data()
        : <String, dynamic>{};

    final availableBalance = _number(wallet['availableBalance']);
    final lockedBalance = _number(wallet['lockedBalance']);
    final returns = _number(investor['totalReturns']);

    // Derive invested principal from actual investment records instead of
    // trusting Investors.totalInvested, which older deposit logic polluted.
    double invested = 0;
    int activeInvestments = 0;

    for (final doc in investmentSnapshot.docs) {
      final data = doc.data();
      final status = (data['status'] ?? 'active')
          .toString()
          .trim()
          .toLowerCase();

      if (status == 'rejected' ||
          status == 'cancelled' ||
          status == 'canceled' ||
          status == 'void') {
        continue;
      }

      invested += _number(
        data['amount'] ?? data['investedAmount'] ?? data['principal'],
      );

      if (status == 'active' || status == 'approved' || status == 'running') {
        activeInvestments++;
      }
    }

    final totalGrowth = invested > 0 ? (returns / invested) * 100 : 0.0;

    // Include wallet cash and invested principal. Locked wallet funds are
    // included as assets too; if your investment workflow moves locked funds
    // into Investments, do not also count the same locked amount there.
    final totalPortfolioValue =
        availableBalance + lockedBalance + invested + returns;

    return {
      'total': totalPortfolioValue,
      'investments': invested,
      'returns': returns,
      'totalGrowth': totalGrowth,
      'apy': _number(investor['apy']),
      'eligibilityScore': _number(investor['eligibilityScore']),
      'activeInvestments': activeInvestments,
      'newInvestments': investor['newInvestments'] ?? 0,
      'monthlyReturn': _number(investor['monthlyReturn']),
      'averageYield': _number(investor['averageYield']),
      'availableBalance': availableBalance,
      'lockedBalance': lockedBalance,
    };
  }
}
