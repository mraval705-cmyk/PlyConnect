import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'firebase_service.dart';

/// Handles real-time Firestore database operations for customer orders.
class OrderService {
  static final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseService.db.collection('orders');

  /// Streams all orders for Admin panel (sorted by date/createdAt).
  static Stream<List<Map<String, dynamic>>> streamAllOrders() {
    return _collection.snapshots().map((snapshot) {
      final list = snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
      return list;
    });
  }

  /// One-time fetch of all orders.
  static Future<List<Map<String, dynamic>>> getOrders() async {
    try {
      final snapshot = await _collection.get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['docId'] = doc.id;
        data['id'] = data['id'] ?? doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error getting orders: $e');
      return [];
    }
  }

  /// Streams orders belonging to a specific customer.
  static Stream<List<Map<String, dynamic>>> streamCustomerOrders(
      String customerIdOrPhone) {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) {
            final data = doc.data();
            data['docId'] = doc.id;
            data['id'] = data['id'] ?? doc.id;
            return data;
          })
          .where((o) =>
              '${o['userId']}' == customerIdOrPhone ||
              '${o['customerPhone']}' == customerIdOrPhone)
          .toList();
    });
  }

  /// Places a new order and automatically deducts ordered quantity from warehouse stock!
  static Future<String> placeOrder(Map<String, dynamic> order) async {
    try {
      final orderNumber =
          order['orderId'] ?? 'ORD-${DateTime.now().millisecondsSinceEpoch % 100000}';
      final docId = order['id'] ?? 'O${DateTime.now().millisecondsSinceEpoch}';

      order['id'] = docId;
      order['orderId'] = orderNumber;
      order['status'] = order['status'] ?? 'Pending';
      order['createdAt'] = FieldValue.serverTimestamp();

      await _collection.doc(docId).set(order);

      // Automatic Stock Deduction:
      final productName = order['name'] ?? order['productName'];
      final quantity = (order['quantity'] ?? 1) as int;

      if (productName != null) {
        final productQuery = await FirebaseService.db
            .collection('products')
            .where('name', isEqualTo: productName)
            .limit(1)
            .get();

        if (productQuery.docs.isNotEmpty) {
          final prodDoc = productQuery.docs.first;
          final currentStock = (prodDoc.data()['stock'] ?? 50) as num;
          final newStock = (currentStock - quantity).clamp(0, 9999).toInt();
          final status = (newStock <= 10) ? 'Low Stock' : 'In Stock';

          await prodDoc.reference.update({
            'stock': newStock,
            'status': status,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          debugPrint(
              'Stock auto-deducted for $productName: $currentStock -> $newStock');
        }
      }

      return docId;
    } catch (e) {
      debugPrint('Error placing order: $e');
      rethrow;
    }
  }

  /// Updates status of an order (Pending -> Confirmed -> Processing -> Delivered).
  static Future<void> updateStatus(String orderId, String newStatus) async {
    try {
      await _collection.doc(orderId).update({
        'status': newStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Error updating order status: $e');
      rethrow;
    }
  }
}
