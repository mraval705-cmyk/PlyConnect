import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../resources/sample_data.dart';
import 'firebase_service.dart';

/// Handles real-time Firestore operations for per-user saved wishlist items.
class WishlistService {
  static final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseService.db.collection('wishlist');

  static String _resolveUserId(String? userId) {
    if (userId != null && userId.isNotEmpty && userId != 'GUEST') {
      return userId;
    }
    final currentId = '${SampleData.currentUser['id'] ?? ''}';
    if (currentId.isNotEmpty && currentId != 'GUEST') {
      return currentId;
    }
    return 'U001';
  }

  /// Streams wishlist items belonging to the active customer.
  static Stream<List<Map<String, dynamic>>> streamWishlist([String? userId]) {
    final uid = _resolveUserId(userId);
    return _collection
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    });
  }

  /// One-time fetch of wishlist items for a customer.
  static Future<List<Map<String, dynamic>>> getWishlist([String? userId]) async {
    final uid = _resolveUserId(userId);
    try {
      final snapshot = await _collection.where('userId', isEqualTo: uid).get();
      return snapshot.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error getting wishlist: $e');
      return [];
    }
  }

  /// Checks whether a product is already in the user's wishlist.
  static Future<bool> isWishlisted(String productId, [String? userId]) async {
    final uid = _resolveUserId(userId);
    final docId = '${uid}_$productId';
    try {
      final direct = await _collection.doc(docId).get();
      if (direct.exists) return true;
      final query = await _collection
          .where('userId', isEqualTo: uid)
          .where('productId', isEqualTo: productId)
          .limit(1)
          .get();
      return query.docs.isNotEmpty;
    } catch (e) {
      debugPrint('Error checking wishlist: $e');
      return false;
    }
  }

  /// Adds a product to the user's Firestore wishlist and SampleData cache.
  static Future<String> addToWishlist(
    Map<String, dynamic> product, [
    String? userId,
  ]) async {
    final uid = _resolveUserId(userId);
    final productId = '${product['id'] ?? product['name']}';
    final docId = '${uid}_$productId';

    final entry = <String, dynamic>{
      'id': docId,
      'userId': uid,
      'productId': productId,
      'name': product['name'] ?? '',
      'brand': product['brand'] ?? '',
      'category': product['category'] ?? '',
      'thickness': product['thickness'] ?? '',
      'price': product['price'] ?? 0,
      'image': product['image'] ?? 'assets/images/club_prime.png',
      'feature': product['feature'] ?? '',
      'description': product['description'] ?? '',
      'createdAt': FieldValue.serverTimestamp(),
    };

    try {
      await _collection.doc(docId).set(entry);
    } catch (e) {
      debugPrint('Error adding to wishlist in Firestore: $e');
    }

    SampleData.wishlist.removeWhere(
      (item) => '${item['id']}' == docId || '${item['productId']}' == productId,
    );
    SampleData.wishlist.insert(0, entry);
    return docId;
  }

  /// Removes an item from the user's Firestore wishlist and SampleData cache.
  static Future<void> removeFromWishlist(
    String idOrProductId, [
    String? userId,
  ]) async {
    final uid = _resolveUserId(userId);
    SampleData.wishlist.removeWhere(
      (item) =>
          '${item['id']}' == idOrProductId ||
          '${item['docId']}' == idOrProductId ||
          '${item['productId']}' == idOrProductId,
    );

    try {
      final direct = await _collection.doc(idOrProductId).get();
      if (direct.exists) {
        await direct.reference.delete();
        return;
      }

      final composite = await _collection.doc('${uid}_$idOrProductId').get();
      if (composite.exists) {
        await composite.reference.delete();
        return;
      }

      final query = await _collection
          .where('userId', isEqualTo: uid)
          .where('productId', isEqualTo: idOrProductId)
          .get();
      for (final doc in query.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      debugPrint('Error removing from wishlist in Firestore: $e');
    }
  }
}
