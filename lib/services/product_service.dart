import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'firebase_service.dart';

/// Handles all real-time Firestore database operations for plywood products.
class ProductService {
  static final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseService.db.collection('products');

  /// Real-time stream of all products. Whenever an admin adds/edits/deletes
  /// a product in Firestore, any screen listening to this stream updates live.
  static Stream<List<Map<String, dynamic>>> streamProducts() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    });
  }

  /// One-time fetch of all products.
  static Future<List<Map<String, dynamic>>> getProducts() async {
    try {
      final snapshot = await _collection.get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error getting products: $e');
      return [];
    }
  }

  /// Adds a new product directly into Cloud Firestore.
  static Future<String> addProduct(Map<String, dynamic> product) async {
    try {
      final customId = product['id'] ?? 'P${DateTime.now().millisecondsSinceEpoch}';
      product['id'] = customId;
      product['createdAt'] = FieldValue.serverTimestamp();
      product['stock'] = product['stock'] ?? 50;
      product['status'] = ((product['stock'] as num) <= 10) ? 'Low Stock' : 'In Stock';

      await _collection.doc(customId).set(product);
      return customId;
    } catch (e) {
      debugPrint('Error adding product: $e');
      rethrow;
    }
  }

  /// Updates an existing product in Cloud Firestore.
  static Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    try {
      data['updatedAt'] = FieldValue.serverTimestamp();
      if (data.containsKey('stock')) {
        final stock = data['stock'] as num;
        data['status'] = (stock <= 10) ? 'Low Stock' : 'In Stock';
      }
      await _collection.doc(id).update(data);
    } catch (e) {
      debugPrint('Error updating product: $e');
      rethrow;
    }
  }

  /// Deletes a product by ID from Cloud Firestore.
  static Future<void> deleteProduct(String id) async {
    try {
      await _collection.doc(id).delete();
    } catch (e) {
      debugPrint('Error deleting product: $e');
      rethrow;
    }
  }

  /// Updates the warehouse sheet count and recalculates stock status.
  static Future<void> updateStock(String id, int newCount) async {
    try {
      final status = (newCount <= 10) ? 'Low Stock' : 'In Stock';
      await _collection.doc(id).update({
        'stock': newCount,
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Error updating stock: $e');
      rethrow;
    }
  }
}
