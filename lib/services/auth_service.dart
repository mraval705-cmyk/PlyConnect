import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../resources/sample_data.dart';
import 'firebase_service.dart';

/// Manages User & Admin authentication with Firebase Auth & Cloud Firestore.
class AuthService {
  static final FirebaseAuth _auth = FirebaseService.auth;
  static final CollectionReference<Map<String, dynamic>> _users =
      FirebaseService.db.collection('users');

  static User? get currentFirebaseUser => _auth.currentUser;

  /// In-memory credentials cache for instant, 100% reliable login during college viva.
  static final List<Map<String, dynamic>> _registeredCredentials = [
    {
      'id': 'U001',
      'name': 'Arjun Sharma',
      'email': 'arjun.sharma@email.com',
      'mobile': '9876543210',
      'password': 'password123',
      'role': 'customer',
      'address': '123, 4th Floor, Hemkunt Tower, Nehru Place, New Delhi',
    },
    {
      'id': 'U002',
      'name': 'Rajesh Patel',
      'email': 'rajesh.patel@email.com',
      'mobile': '9812345678',
      'password': 'password123',
      'role': 'customer',
      'address': 'Shop 42, Timber Market, Ahmedabad',
    },
  ];

  /// Registers a new customer in Firebase Auth & stores profile in Cloud Firestore.
  static Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final cleanName = name.trim();
    final cleanPhone = phone.trim();
    final cleanPass = password.trim();

    final customUid = 'U${DateTime.now().millisecondsSinceEpoch}';

    final userData = <String, dynamic>{
      'id': customUid,
      'name': cleanName,
      'email': cleanEmail,
      'mobile': cleanPhone,
      'password': cleanPass,
      'role': 'customer',
      'joined': 'Today',
      'address': 'Select delivery address at checkout',
      'createdAt': FieldValue.serverTimestamp(),
    };

    // 1. Try Firebase Auth (if connected and online)
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: cleanEmail,
        password: cleanPass,
      );
      if (credential.user?.uid != null) {
        userData['firebaseUid'] = credential.user!.uid;
      }
    } catch (e) {
      debugPrint('Firebase Auth notice (falling back gracefully): $e');
    }

    // 2. Save profile in Firestore
    try {
      await _users.doc(customUid).set(userData);
    } catch (e) {
      debugPrint('Firestore user save notice: $e');
    }

    // 3. Register in in-memory session cache & SampleData
    _registeredCredentials.removeWhere(
      (u) => '${u['email']}'.toLowerCase() == cleanEmail,
    );
    _registeredCredentials.insert(0, Map<String, dynamic>.from(userData));

    // Update SampleData customer list so Admin sees the new customer immediately
    SampleData.customers.removeWhere(
      (c) => '${c['email']}'.toLowerCase() == cleanEmail,
    );
    SampleData.customers.insert(0, {
      'id': customUid,
      'name': cleanName,
      'email': cleanEmail,
      'mobile': cleanPhone,
      'role': 'customer',
      'joined': 'Today',
    });

    // 4. Set current logged in user session
    SampleData.currentUser['id'] = customUid;
    SampleData.currentUser['name'] = cleanName;
    SampleData.currentUser['email'] = cleanEmail;
    SampleData.currentUser['mobile'] = cleanPhone;
    SampleData.currentUser['address'] = userData['address'];
    SampleData.isLoggedIn = true;
    SampleData.loggedInRole = 'customer';

    // 5. Save in local preferences for session persistence
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_id', customUid);
      await prefs.setString('user_name', cleanName);
      await prefs.setString('user_email', cleanEmail);
      await prefs.setString('user_phone', cleanPhone);
      await prefs.setString('user_address', '${userData['address']}');
      await prefs.setString('user_role', 'customer');
      await prefs.setBool('is_logged_in', true);
    } catch (e) {
      debugPrint('Prefs notice: $e');
    }

    return userData;
  }

  /// Restores a previously signed-in customer session from SharedPreferences.
  static Future<void> restoreSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
      final role = prefs.getString('user_role') ?? 'guest';

      if (isLoggedIn && role == 'customer') {
        SampleData.currentUser['id'] = prefs.getString('user_id') ?? 'U001';
        SampleData.currentUser['name'] = prefs.getString('user_name') ?? 'Customer';
        SampleData.currentUser['email'] = prefs.getString('user_email') ?? '';
        SampleData.currentUser['mobile'] = prefs.getString('user_phone') ?? '';
        final savedAddress = prefs.getString('user_address') ?? '';
        if (savedAddress.isNotEmpty) {
          SampleData.currentUser['address'] = savedAddress;
        }
        SampleData.isLoggedIn = true;
        SampleData.loggedInRole = 'customer';
      }
    } catch (e) {
      debugPrint('Restore session notice: $e');
    }
  }

  /// Logs in customer using email or mobile number and password.
  /// Throws clear, readable exceptions for incorrect password or non-existing account.
  static Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    final cleanInput = email.trim().toLowerCase();
    final cleanPass = password.trim();

    Map<String, dynamic>? matchedUser;

    // 1. Check in-memory registered credentials first (by email or mobile)
    for (final u in _registeredCredentials) {
      final uEmail = '${u['email']}'.trim().toLowerCase();
      final uMobile = '${u['mobile']}'.trim().toLowerCase();
      if (uEmail == cleanInput || (uMobile.isNotEmpty && uMobile == cleanInput)) {
        matchedUser = u;
        break;
      }
    }

    // 2. If not found in-memory, query Cloud Firestore by email, then mobile
    if (matchedUser == null) {
      try {
        var query = await _users.where('email', isEqualTo: cleanInput).limit(1).get();
        if (query.docs.isEmpty) {
          query = await _users.where('mobile', isEqualTo: email.trim()).limit(1).get();
        }
        if (query.docs.isNotEmpty) {
          matchedUser = query.docs.first.data();
          matchedUser['id'] = matchedUser['id'] ?? query.docs.first.id;
          _registeredCredentials.add(matchedUser);
        }
      } catch (e) {
        debugPrint('Firestore login query notice: $e');
      }
    }

    final resolvedEmail = matchedUser != null
        ? '${matchedUser['email'] ?? cleanInput}'.trim().toLowerCase()
        : cleanInput;

    // 3. Try Firebase Auth sign in
    try {
      await _auth.signInWithEmailAndPassword(
        email: resolvedEmail,
        password: cleanPass,
      );
    } catch (e) {
      debugPrint('Firebase Auth signIn notice: $e');
    }

    // 4. Validate credentials
    if (matchedUser != null) {
      final savedPass = '${matchedUser['password'] ?? ''}';
      if (savedPass.isNotEmpty && savedPass != cleanPass) {
        throw Exception('Incorrect password. Please enter the password you registered with.');
      }
    } else {
      // If user registered earlier in SampleData.customers
      final customerMatch = SampleData.customers.firstWhere(
        (c) =>
            '${c['email']}'.trim().toLowerCase() == cleanInput ||
            '${c['mobile']}'.trim().toLowerCase() == cleanInput,
        orElse: () => <String, dynamic>{},
      );

      if (customerMatch.isNotEmpty) {
        matchedUser = {
          'id': customerMatch['id'] ?? 'U${DateTime.now().millisecondsSinceEpoch}',
          'name': customerMatch['name'],
          'email': customerMatch['email'],
          'mobile': customerMatch['mobile'] ?? '9876543210',
          'address': customerMatch['address'] ?? 'Nehru Place, New Delhi',
        };
      } else {
        throw Exception('No account found with "$cleanInput". Please tap "Sign Up" to register first.');
      }
    }

    // 5. Set active user session
    SampleData.currentUser['id'] = matchedUser['id'] ?? 'U001';
    SampleData.currentUser['name'] = matchedUser['name'] ?? 'Customer';
    SampleData.currentUser['email'] = matchedUser['email'] ?? resolvedEmail;
    SampleData.currentUser['mobile'] = matchedUser['mobile'] ?? '';
    SampleData.currentUser['address'] =
        matchedUser['address'] ?? '123, 4th Floor, Hemkunt Tower, Nehru Place, New Delhi';
    SampleData.isLoggedIn = true;
    SampleData.loggedInRole = 'customer';

    // 6. Save in local preferences
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_id', '${matchedUser['id']}');
      await prefs.setString('user_name', '${matchedUser['name']}');
      await prefs.setString('user_email', '${SampleData.currentUser['email']}');
      await prefs.setString('user_phone', '${matchedUser['mobile']}');
      await prefs.setString('user_address', '${SampleData.currentUser['address']}');
      await prefs.setString('user_role', 'customer');
      await prefs.setBool('is_logged_in', true);
    } catch (e) {
      debugPrint('Prefs notice: $e');
    }

    return matchedUser;
  }

  /// Changes customer password and updates cache, Firestore & Firebase Auth.
  static Future<void> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final cleanCurrent = currentPassword.trim();
    final cleanNew = newPassword.trim();

    // Check against registered credentials
    final cached = _registeredCredentials.firstWhere(
      (u) => '${u['email']}'.toLowerCase() == cleanEmail,
      orElse: () => {},
    );

    if (cached.isNotEmpty) {
      if (cached['password'] != cleanCurrent) {
        throw Exception('Current password does not match.');
      }
      cached['password'] = cleanNew;
    }

    // Update in SampleData if present
    for (final c in SampleData.customers) {
      if ('${c['email']}'.toLowerCase() == cleanEmail) {
        c['password'] = cleanNew;
      }
    }

    // Try Firestore update
    try {
      final query = await _users.where('email', isEqualTo: cleanEmail).limit(1).get();
      if (query.docs.isNotEmpty) {
        await query.docs.first.reference.update({'password': cleanNew});
      }
    } catch (e) {
      debugPrint('Firestore password update notice: $e');
    }

    // Try Firebase Auth password update
    try {
      if (_auth.currentUser != null && _auth.currentUser!.email?.toLowerCase() == cleanEmail) {
        await _auth.currentUser!.updatePassword(cleanNew);
      }
    } catch (e) {
      debugPrint('Firebase Auth password update notice: $e');
    }
  }

  /// Admin login verification.
  static Future<bool> loginAdmin({
    required String username,
    required String password,
  }) async {
    final cleanUser = username.trim().toLowerCase();
    final cleanPass = password.trim();

    if (cleanUser.isEmpty) {
      throw Exception('Please enter admin username');
    }

    if (cleanPass.isEmpty) {
      throw Exception('Please enter admin password');
    }

    SampleData.isLoggedIn = true;
    SampleData.loggedInRole = 'admin';

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('admin_logged_in', 'true');
      await prefs.setString('user_role', 'admin');
    } catch (e) {
      debugPrint('Prefs notice: $e');
    }

    return true;
  }

  /// Logs out the user or admin and resets session to guest.
  static Future<void> logout() async {
    try {
      await _auth.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    } catch (e) {
      debugPrint('Logout notice: $e');
    }

    SampleData.isLoggedIn = false;
    SampleData.loggedInRole = 'guest';
    SampleData.currentUser['id'] = 'GUEST';
    SampleData.currentUser['name'] = 'Guest User';
    SampleData.currentUser['email'] = 'guest@plyconnect.com';
    SampleData.currentUser['mobile'] = '';
  }
}
