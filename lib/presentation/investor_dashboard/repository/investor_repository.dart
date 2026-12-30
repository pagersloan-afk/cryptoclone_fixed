import 'package:cloud_firestore/cloud_firestore.dart';

class InvestorRepository {
  final _db = FirebaseFirestore.instance;

  Future<Map<String, dynamic>> fetchUser(String uid) async {
    final doc = await _db.collection("Users").doc(uid).get();
    final data = doc.data() ?? {};
    data["uid"] = doc.id;
    return data;
  }

  Future<Map<String, dynamic>> fetchInvestor(String uid) async {
    final doc = await _db.collection("Investors").doc(uid).get();
    final data = doc.data() ?? {};
    data["uid"] = doc.id;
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
      data["uid"] = snap.docs.first.id;
      return data;
    }
    return {};
  }

  /// Reads both supported ownership fields because existing transaction
  /// writers use `userId`, while some investor-specific records use
  /// `investorId`. Merge by document ID to avoid duplicate entries.
  Future<List<Map<String, dynamic>>> fetchTransactions(String uid) async {
    final collection = _db.collection("Transactions");

    final results = await Future.wait([
      collection
          .where("userId", isEqualTo: uid)
          .orderBy("timestamp", descending: true)
          .limit(20)
          .get(),
      collection
          .where("investorId", isEqualTo: uid)
          .orderBy("timestamp", descending: true)
          .limit(20)
          .get(),
    ]);

    final byId = <String, Map<String, dynamic>>{};
    for (final snapshot in results) {
      for (final doc in snapshot.docs) {
        byId[doc.id] = <String, dynamic>{
          ...doc.data(),
          "uid": doc.id,
        };
      }
    }

    final transactions = byId.values.toList();
    transactions.sort((a, b) {
      final aTime = _timestamp(a["timestamp"]);
      final bTime = _timestamp(b["timestamp"]);
      if (aTime == null && bTime == null) return 0;
      if (aTime == null) return 1;
      if (bTime == null) return -1;
      return bTime.compareTo(aTime);
    });

    return transactions.take(20).toList();
  }

  DateTime? _timestamp(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  Future<List<Map<String, dynamic>>> fetchInvestments(String uid) async {
    final snap = await _db
        .collection("Investments")
        .where("investorId", isEqualTo: uid)
        .get();

    return snap.docs.map((d) {
      final data = d.data();
      data["uid"] = d.id;
      return data;
    }).toList();
  }

  Future<void> saveSsn(String userId, String ssn) async {
    await _db.collection("Users").doc(userId).update({"ssn": ssn});
  }

  Future<void> saveKycDocument(
    String investorId,
    String field,
    String url,
  ) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.$field": url,
    });
  }

  Future<void> updateKycStatus(String investorId, String status) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": status,
      "kyc.submittedAt": DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> approveKyc(String investorId, String adminName) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": "verified",
      "kyc.verifiedAt": DateTime.now().millisecondsSinceEpoch,
      "kyc.adminReviewer": adminName,
    });
  }

  Future<void> rejectKyc(String investorId, String reason) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": "rejected",
      "kyc.rejectionReason": reason,
    });
  }
}
