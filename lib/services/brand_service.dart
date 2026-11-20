import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'firebase_service.dart';

/// Handles real-time Firestore operations for Plywood Brands.
class BrandService {
  static final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseService.db.collection('brands');

  /// Streams all brands in real time.
  static Stream<List<Map<String, dynamic>>> streamBrands() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    });
  }

  /// One-time fetch of brands.
  static Future<List<Map<String, dynamic>>> getBrands() async {
    try {
      final snapshot = await _collection.get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error getting brands: $e');
      return [];
    }
  }

  /// Adds a new brand to Firestore.
  static Future<String> addBrand(Map<String, dynamic> brand) async {
    try {
      final customId =
          brand['id'] ?? 'B${DateTime.now().millisecondsSinceEpoch}';
      brand['id'] = customId;
      brand['createdAt'] = FieldValue.serverTimestamp();

      await _collection.doc(customId).set(brand);
      return customId;
    } catch (e) {
      debugPrint('Error adding brand: $e');
      rethrow;
    }
  }

  /// Updates an existing brand in Firestore.
  static Future<void> updateBrand(String id, Map<String, dynamic> data) async {
    try {
      data['updatedAt'] = FieldValue.serverTimestamp();
      await _collection.doc(id).update(data);
    } catch (e) {
      debugPrint('Error updating brand: $e');
      rethrow;
    }
  }

  /// Deletes a brand by ID from Firestore.
  static Future<void> deleteBrand(String id) async {
    try {
      await _collection.doc(id).delete();
    } catch (e) {
      debugPrint('Error deleting brand: $e');
      rethrow;
    }
  }
}
