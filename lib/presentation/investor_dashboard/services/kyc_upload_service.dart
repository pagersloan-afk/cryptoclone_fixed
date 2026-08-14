import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class KycUploadService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final SupabaseClient _supabase = Supabase.instance.client;

  // ------------------------------------------------------------
  // ⭐ Save SSN
  // ------------------------------------------------------------
  Future<void> saveSsn({required String userId, required String ssn}) async {
    await _db.collection("Users").doc(userId).update({"ssn": ssn});
  }

  // ------------------------------------------------------------
  // ⭐ Save ID Type
  // ------------------------------------------------------------
  Future<void> saveIdType({
    required String investorId,
    required String idType,
  }) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.idType": idType,
    });
  }

  // ------------------------------------------------------------
  // ⭐ Upload file (Web + Mobile)
  // ------------------------------------------------------------
  Future<Map<String, String>?> uploadToSupabase({
    required String investorId,
    required String fileName,
  }) async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );

    if (picked == null || picked.files.isEmpty) {
      return null;
    }

    final file = picked.files.single;
    final storagePath = "$investorId/$fileName"; // ⭐ FIXED

    // ⭐ WEB: upload bytes
    if (file.bytes != null) {
      try {
        print("Uploading to Supabase...");
        print("Bucket: kyc");
        print("Path: $storagePath");
        print("Bytes length: ${file.bytes!.length}");

        final response = await _supabase.storage
            .from("kyc")
            .uploadBinary(
              storagePath,
              file.bytes!,
              fileOptions: const FileOptions(upsert: true),
            );

        print("UPLOAD SUCCESS: $response");
      } catch (e) {
        print("UPLOAD ERROR: $e");

        if (e is StorageException) {
          print("SUPABASE ERROR MESSAGE: ${e.message}");
          print("SUPABASE STATUS CODE: ${e.statusCode}");
          print("SUPABASE ERROR BODY: ${e.error}");
        }

        rethrow;
      }
    }
    // ⭐ MOBILE: upload file path
    else if (file.path != null) {
      await _supabase.storage
          .from("kyc")
          .upload(
            storagePath,
            File(file.path!),
            fileOptions: const FileOptions(upsert: true),
          );
    } else {
      throw Exception("No file data available");
    }

    final publicUrl = _supabase.storage.from("kyc").getPublicUrl(storagePath);

    return {
      "url": publicUrl,
      "name": file.name, // ⭐ For preview
    };
  }

  // ------------------------------------------------------------
  // ⭐ Save document URL
  // ------------------------------------------------------------
  Future<void> saveDocumentUrl({
    required String investorId,
    required String field,
    required String url,
  }) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.$field": url,
    });
  }

  // ------------------------------------------------------------
  // ⭐ Submit KYC
  // ------------------------------------------------------------
  Future<void> submitKyc(String investorId) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": "pending",
      "kyc.submittedAt": DateTime.now().millisecondsSinceEpoch,
    });
  }

  // ------------------------------------------------------------
  // ⭐ Admin Approve
  // ------------------------------------------------------------
  Future<void> approveKyc({
    required String investorId,
    required String adminName,
  }) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": "verified",
      "kyc.verifiedAt": DateTime.now().millisecondsSinceEpoch,
      "kyc.adminReviewer": adminName,
      "kyc.rejectionReason": null,
    });
  }

  // ------------------------------------------------------------
  // ⭐ Admin Reject
  // ------------------------------------------------------------
  Future<void> rejectKyc({
    required String investorId,
    required String reason,
  }) async {
    await _db.collection("Investors").doc(investorId).update({
      "kyc.status": "rejected",
      "kyc.rejectionReason": reason,
    });
  }

  // ------------------------------------------------------------
  // ⭐ Upload Government ID — FRONT
  // ------------------------------------------------------------
  Future<Map<String, String>?> uploadGovernmentIdFront(
    String investorId,
  ) async {
    return await uploadToSupabase(
      investorId: investorId,
      fileName: "government_id_front.jpg",
    );
  }

  // ------------------------------------------------------------
  // ⭐ Upload Government ID — BACK
  // ------------------------------------------------------------
  Future<Map<String, String>?> uploadGovernmentIdBack(String investorId) async {
    return await uploadToSupabase(
      investorId: investorId,
      fileName: "government_id_back.jpg",
    );
  }

  // ------------------------------------------------------------
  // ⭐ Upload Address Proof
  // ------------------------------------------------------------
  Future<Map<String, String>?> uploadAddressProof(String investorId) async {
    return await uploadToSupabase(
      investorId: investorId,
      fileName: "address_proof.jpg",
    );
  }

  // ------------------------------------------------------------
  // ⭐ Upload Selfie
  // ------------------------------------------------------------
  Future<Map<String, String>?> uploadSelfie(String investorId) async {
    return await uploadToSupabase(
      investorId: investorId,
      fileName: "selfie.jpg",
    );
  }
}
