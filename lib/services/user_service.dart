import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../resources/sample_data.dart';
import 'firebase_service.dart';

/// Handles Firestore database operations for customer profiles, delivery
/// addresses, and the shop admin profile.
class UserService {
  static final CollectionReference<Map<String, dynamic>> _users =
      FirebaseService.db.collection('users');
  static final DocumentReference<Map<String, dynamic>> _adminDoc =
      FirebaseService.db.collection('settings').doc('admin_profile');

  /// Real-time stream of all registered customers.
  static Stream<List<Map<String, dynamic>>> streamCustomers() {
    return _users.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    });
  }

  /// One-time fetch of all registered customers.
  static Future<List<Map<String, dynamic>>> getCustomers() async {
    try {
      final snapshot = await _users.get();
      return snapshot.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error getting customers: $e');
      return [];
    }
  }

  /// Finds the Firestore user document by ID or email.
  static Future<DocumentReference<Map<String, dynamic>>?> _findUserDoc({
    String? userId,
    String? email,
  }) async {
    if (userId != null && userId.isNotEmpty && userId != 'GUEST') {
      final direct = await _users.doc(userId).get();
      if (direct.exists) return direct.reference;
    }
    if (email != null && email.trim().isNotEmpty) {
      final query = await _users
          .where('email', isEqualTo: email.trim().toLowerCase())
          .limit(1)
          .get();
      if (query.docs.isNotEmpty) return query.docs.first.reference;
    }
    return null;
  }

  /// Updates a customer's profile fields in Firestore and in-memory SampleData.
  static Future<void> updateCustomerProfile({
    String? userId,
    String? currentEmail,
    required String name,
    required String email,
    required String mobile,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanMobile = mobile.trim();

    SampleData.updateProfile(
      name: cleanName,
      email: cleanEmail,
      mobile: cleanMobile,
    );

    try {
      final docRef = await _findUserDoc(
        userId: userId ?? '${SampleData.currentUser['id'] ?? ''}',
        email: currentEmail ?? SampleData.emailText,
      );
      final payload = <String, dynamic>{
        'name': cleanName,
        'email': cleanEmail,
        'mobile': cleanMobile,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (docRef != null) {
        await docRef.update(payload);
      } else {
        final fallbackId =
            (userId != null && userId.isNotEmpty && userId != 'GUEST')
                ? userId
                : '${SampleData.currentUser['id'] ?? 'U001'}';
        await _users.doc(fallbackId).set({
          'id': fallbackId,
          ...payload,
          'role': 'customer',
        }, SetOptions(merge: true));
      }
    } catch (e) {
      debugPrint('Error updating customer profile in Firestore: $e');
    }
  }

  /// Updates a customer's delivery address in Firestore and SampleData.
  static Future<void> updateCustomerAddress({
    String? userId,
    String? email,
    required String address,
  }) async {
    final cleanAddress = address.trim();
    SampleData.updateProfile(address: cleanAddress);

    try {
      final docRef = await _findUserDoc(
        userId: userId ?? '${SampleData.currentUser['id'] ?? ''}',
        email: email ?? SampleData.emailText,
      );
      if (docRef != null) {
        await docRef.update({
          'address': cleanAddress,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      debugPrint('Error updating customer address in Firestore: $e');
    }
  }

  /// Deletes a customer record from Firestore.
  static Future<void> deleteCustomer(String userId) async {
    try {
      await _users.doc(userId).delete();
      SampleData.customers.removeWhere((c) => '${c['id']}' == userId);
    } catch (e) {
      debugPrint('Error deleting customer: $e');
      rethrow;
    }
  }

  /// Fetches the admin profile from `settings/admin_profile`.
  static Future<Map<String, dynamic>?> getAdminProfile() async {
    try {
      final doc = await _adminDoc.get();
      if (doc.exists && doc.data() != null) {
        return Map<String, dynamic>.from(doc.data()!);
      }
    } catch (e) {
      debugPrint('Error loading admin profile: $e');
    }
    return null;
  }

  /// Updates the admin profile in Firestore (`settings/admin_profile`) and SampleData.
  static Future<void> updateAdminProfile({
    required String name,
    required String email,
    required String mobile,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim();
    final cleanMobile = mobile.trim();

    SampleData.updateAdminProfile(
      name: cleanName,
      email: cleanEmail,
      mobile: cleanMobile,
    );

    try {
      await _adminDoc.set({
        'name': cleanName,
        'email': cleanEmail,
        'mobile': cleanMobile,
        'role': SampleData.adminUser['role'] ?? 'SHOP OWNER & ADMINISTRATOR',
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Error updating admin profile in Firestore: $e');
    }
  }
}
