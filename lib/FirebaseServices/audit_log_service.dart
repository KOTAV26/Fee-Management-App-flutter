import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuditLogService {
  static Future<void> logAction({
    required String action,
    required String status,
    required String description,
  }) async {
    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection("audit_logs").add({
      "action": action,
      "status": status,
      "description": description,
      "userId": user?.uid ?? "Guest",
      "email": user?.email ?? "Guest",
      "timestamp": FieldValue.serverTimestamp(),
    });
  }
}