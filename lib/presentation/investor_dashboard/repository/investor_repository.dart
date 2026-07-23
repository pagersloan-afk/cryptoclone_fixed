import 'package:cloud_firestore/cloud_firestore.dart';

class InvestorRepository {
  final _db = FirebaseFirestore.instance;

  Future<Map<String, dynamic>> fetchInvestor(String uid) async {
    final doc = await _db.collection("Investors").doc(uid).get();
    return doc.data() ?? {};
  }

  Future<Map<String, dynamic>> fetchWallet(String uid) async {
    final snap = await _db
        .collection("Wallets")
        .where("investorId", isEqualTo: uid)
        .limit(1)
        .get();

    return snap.docs.isNotEmpty ? snap.docs.first.data() : {};
  }

  Future<List<Map<String, dynamic>>> fetchTransactions(String uid) async {
    final snap = await _db
        .collection("Transactions")
        .where("investorId", isEqualTo: uid)
        .orderBy("timestamp", descending: true)
        .get();

    return snap.docs.map((d) => d.data()).toList();
  }

  Future<List<Map<String, dynamic>>> fetchInvestments(String uid) async {
    final snap = await _db
        .collection("Investments")
        .where("investorId", isEqualTo: uid)
        .get();

    return snap.docs.map((d) => d.data()).toList();
  }
}
