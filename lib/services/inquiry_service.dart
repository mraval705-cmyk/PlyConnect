import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'firebase_service.dart';

/// Handles Firestore operations for customer/guest contact inquiries and
/// shop contact settings (`settings/shop_info`).
class InquiryService {
  static final CollectionReference<Map<String, dynamic>> _inquiries =
      FirebaseService.db.collection('inquiries');
  static final DocumentReference<Map<String, dynamic>> _shopInfoDoc =
      FirebaseService.db.collection('settings').doc('shop_info');

  /// Submits a new inquiry/quote request to Cloud Firestore.
  static Future<String> submitInquiry({
    required String name,
    required String phone,
    String email = '',
    required String message,
  }) async {
    final docId = 'INQ${DateTime.now().millisecondsSinceEpoch}';
    final payload = <String, dynamic>{
      'id': docId,
      'name': name.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'message': message.trim(),
      'status': 'New',
      'createdAt': FieldValue.serverTimestamp(),
    };

    try {
      await _inquiries.doc(docId).set(payload);
    } catch (e) {
      debugPrint('Error submitting inquiry: $e');
      rethrow;
    }

    return docId;
  }

  /// Streams all inquiries for admin review.
  static Stream<List<Map<String, dynamic>>> streamInquiries() {
    return _inquiries.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    });
  }

  /// Updates an inquiry status (`New` -> `Replied` -> `Closed`).
  static Future<void> updateStatus(String inquiryId, String status) async {
    try {
      await _inquiries.doc(inquiryId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Error updating inquiry status: $e');
      rethrow;
    }
  }

  /// Loads shop contact information from `settings/shop_info`.
  static Future<Map<String, dynamic>?> getShopInfo() async {
    try {
      final doc = await _shopInfoDoc.get();
      if (doc.exists && doc.data() != null) {
        return Map<String, dynamic>.from(doc.data()!);
      }
    } catch (e) {
      debugPrint('Error loading shop info: $e');
    }
    return null;
  }
}
