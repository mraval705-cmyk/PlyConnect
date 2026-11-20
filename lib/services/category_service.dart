import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'firebase_service.dart';

/// Handles real-time Firestore operations for Plywood Categories.
class CategoryService {
  static final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseService.db.collection('categories');

  /// Streams all categories in real time.
  static Stream<List<Map<String, dynamic>>> streamCategories() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    });
  }

  /// One-time fetch of categories.
  static Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      final snapshot = await _collection.get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error getting categories: $e');
      return [];
    }
  }

  /// Adds a new category to Firestore.
  static Future<String> addCategory(Map<String, dynamic> category) async {
    try {
      final customId =
          category['id'] ?? 'C${DateTime.now().millisecondsSinceEpoch}';
      category['id'] = customId;
      category['createdAt'] = FieldValue.serverTimestamp();

      await _collection.doc(customId).set(category);
      return customId;
    } catch (e) {
      debugPrint('Error adding category: $e');
      rethrow;
    }
  }

  /// Updates an existing category in Firestore.
  static Future<void> updateCategory(
      String id, Map<String, dynamic> data) async {
    try {
      data['updatedAt'] = FieldValue.serverTimestamp();
      await _collection.doc(id).update(data);
    } catch (e) {
      debugPrint('Error updating category: $e');
      rethrow;
    }
  }

  /// Deletes a category by ID from Firestore.
  static Future<void> deleteCategory(String id) async {
    try {
      await _collection.doc(id).delete();
    } catch (e) {
      debugPrint('Error deleting category: $e');
      rethrow;
    }
  }
}
