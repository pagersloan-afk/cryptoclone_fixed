import 'package:cloud_firestore/cloud_firestore.dart';

class InvestorPortfolioRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Map<String, dynamic>> load(String investorId) async {
    // -----------------------------
    // INVESTOR METRICS (Investors collection)
    // -----------------------------
    final investorDoc = await _firestore
        .collection("Investors")
        .doc(investorId)
        .get();

    final invested = (investorDoc["totalInvested"] ?? 0).toDouble();
    final returns = (investorDoc["totalReturns"] ?? 0).toDouble();

    // ⭐ CORRECT totalGrowth formula
    final totalGrowth = invested > 0 ? ((returns / invested) * 100) : 0.0;

    // ⭐ UPDATE FIRESTORE WITH CORRECT VALUE
    await investorDoc.reference.update({"totalGrowth": totalGrowth});

    final apy = (investorDoc["apy"] ?? 0).toDouble();
    final eligibilityScore = (investorDoc["eligibilityScore"] ?? 0).toDouble();
    final activeInvestments = investorDoc["activeInvestments"] ?? 0;
    final newInvestments = investorDoc["newInvestments"] ?? 0;
    final monthlyReturn = (investorDoc["monthlyReturn"] ?? 0).toDouble();
    final averageYield = (investorDoc["averageYield"] ?? 0).toDouble();

    // -----------------------------
    // PORTFOLIO VALUE
    // -----------------------------
    final totalPortfolioValue = invested + returns;

    return {
      "total": totalPortfolioValue,
      "investments": invested,
      "returns": returns,
      "totalGrowth": totalGrowth, // ⭐ Correct dynamic value
      "apy": apy,
      "eligibilityScore": eligibilityScore,
      "activeInvestments": activeInvestments,
      "newInvestments": newInvestments,
      "monthlyReturn": monthlyReturn,
      "averageYield": averageYield,
    };
  }
}
