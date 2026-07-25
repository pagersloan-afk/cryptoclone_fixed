import 'package:cloud_firestore/cloud_firestore.dart';

class InvestorRepository {
  final _db = FirebaseFirestore.instance;

  // ⭐ NEW — Fetch user document with ID injected
  Future<Map<String, dynamic>> fetchUser(String uid) async {
    final doc = await _db.collection("Users").doc(uid).get();
    final data = doc.data() ?? {};
    data["uid"] = doc.id; // ⭐ inject Firestore doc ID
    return data;
  }

  Future<Map<String, dynamic>> fetchInvestor(String uid) async {
    final doc = await _db.collection("Investors").doc(uid).get();
    final data = doc.data() ?? {};
    data["uid"] = doc.id; // ⭐ inject Firestore doc ID
    return data;
  }

  Future<Map<String, dynamic>> fetchWallet(String uid) async {
    final snap = await _db
        .collection("Wallets")
        .where("investorId", isEqualTo: uid)
        .limit(1)
        .get();

    if (snap.docs.isNotEmpty) {
      final data = snap.docs.first.data();
      data["uid"] = snap.docs.first.id; // ⭐ inject Firestore doc ID
      return data;
    }
    return {};
  }

  Future<List<Map<String, dynamic>>> fetchTransactions(String uid) async {
    final snap = await _db
        .collection("Transactions")
        .where("investorId", isEqualTo: uid)
        .orderBy("timestamp", descending: true)
        .get();

    return snap.docs.map((d) {
      final data = d.data();
      data["uid"] = d.id; // ⭐ inject Firestore doc ID
      return data;
    }).toList();
  }

  Future<List<Map<String, dynamic>>> fetchInvestments(String uid) async {
    final snap = await _db
        .collection("Investments")
        .where("investorId", isEqualTo: uid)
        .get();

    return snap.docs.map((d) {
      final data = d.data();
      data["uid"] = d.id; // ⭐ inject Firestore doc ID
      return data;
    }).toList();
  }
}
