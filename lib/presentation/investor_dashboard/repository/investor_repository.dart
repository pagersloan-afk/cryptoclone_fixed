import 'package:cloud_firestore/cloud_firestore.dart';

class InvestorRepository {
  final _db = FirebaseFirestore.instance;

  // ⭐ Fetch user document
  Future<Map<String, dynamic>> fetchUser(String uid) async {
    final doc = await _db.collection("Users").doc(uid).get();
    final data = doc.data() ?? {};
    data["uid"] = doc.id;
    return data;
  }

  // ⭐ Fetch investor document
  Future<Map<String, dynamic>> fetchInvestor(String uid) async {
    final doc = await _db.collection("Investors").doc(uid).get();
    final data = doc.data() ?? {};
    data["uid"] = doc.id;
    return data;
  }

  // ⭐ Fetch wallet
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

  // ⭐ Fetch transactions
  Future<List<Map<String, dynamic>>> fetchTransactions(String uid) async {
    final snap = await _db
        .collection("Transactions")
        .where("investorId", isEqualTo: uid)
        .orderBy("timestamp", descending: true)
        .get();

    return snap.docs.map((d) {
      final data = d.data();
      data["uid"] = d.id;
      return data;
    }).toList();
  }

  // ⭐ Fetch investments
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

  // ------------------------------------------------------------
  // ⭐ KYC WRITE OPERATIONS
  // ------------------------------------------------------------

  // ⭐ Save SSN (Users collection)
  Future<void> saveSsn(String userId, String ssn) async {
    await _db.collection("Users").doc(userId).update({"ssn": ssn});
  }

  // ⭐ Save KYC document URL (Investors collection)
  Future<void> saveKycDocument(
    String investorId,
    String field,
    String url,
  ) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.$field": url,
    });
  }

  // ⭐ Update KYC status (Investors collection)
  Future<void> updateKycStatus(String investorId, String status) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": status,
      "kyc.submittedAt": DateTime.now().millisecondsSinceEpoch,
    });
  }

  // ⭐ Admin approves KYC
  Future<void> approveKyc(String investorId, String adminName) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": "verified",
      "kyc.verifiedAt": DateTime.now().millisecondsSinceEpoch,
      "kyc.adminReviewer": adminName,
    });
  }

  // ⭐ Admin rejects KYC
  Future<void> rejectKyc(String investorId, String reason) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": "rejected",
      "kyc.rejectionReason": reason,
    });
  }
}
