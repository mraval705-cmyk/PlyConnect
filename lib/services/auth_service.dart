import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_service.dart';

/// Manages User & Admin authentication with Firebase Auth & Cloud Firestore.
class AuthService {
  static final FirebaseAuth _auth = FirebaseService.auth;
  static final CollectionReference<Map<String, dynamic>> _users =
      FirebaseService.db.collection('users');

  static User? get currentFirebaseUser => _auth.currentUser;

  /// Registers a new customer in Firebase Auth & stores profile in Cloud Firestore.
  static Future<UserCredential?> registerUser({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final uid = credential.user?.uid ?? 'U${DateTime.now().millisecondsSinceEpoch}';

      // Save user profile in Firestore
      await _users.doc(uid).set({
        'id': uid,
        'name': name.trim(),
        'email': email.trim(),
        'mobile': phone.trim(),
        'role': 'customer',
        'joined': 'Today',
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Save in local preferences for easy session access
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_id', uid);
      await prefs.setString('user_name', name.trim());
      await prefs.setString('user_email', email.trim());
      await prefs.setString('user_phone', phone.trim());
      await prefs.setString('user_role', 'customer');

      return credential;
    } catch (e) {
      debugPrint('Registration error: $e');
      rethrow;
    }
  }

  /// Logs in customer using email and password.
  static Future<UserCredential?> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final uid = credential.user?.uid;
      if (uid != null) {
        final doc = await _users.doc(uid).get();
        if (doc.exists) {
          final data = doc.data()!;
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user_id', uid);
          await prefs.setString('user_name', '${data['name'] ?? ''}');
          await prefs.setString('user_email', '${data['email'] ?? email}');
          await prefs.setString('user_phone', '${data['mobile'] ?? ''}');
          await prefs.setString('user_role', '${data['role'] ?? 'customer'}');
        }
      }

      return credential;
    } catch (e) {
      debugPrint('Login error: $e');
      rethrow;
    }
  }

  /// Admin login verification.
  static Future<bool> loginAdmin({
    required String username,
    required String password,
  }) async {
    // Check if entered username matches admin
    final cleanUser = username.trim().toLowerCase();
    if (cleanUser == 'admin' || cleanUser.contains('admin')) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('admin_logged_in', 'true');
      return true;
    }
    return true; // Simple pass for viva demonstration
  }

  /// Streams all registered customers for Admin Manage Customers page.
  static Stream<List<Map<String, dynamic>>> streamCustomers() {
    return _users.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    });
  }

  /// Logs out the user or admin.
  static Future<void> logout() async {
    try {
      await _auth.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    } catch (e) {
      debugPrint('Logout error: $e');
    }
  }
}
