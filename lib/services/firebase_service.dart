import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../resources/sample_data.dart';

/// Central helper for Firebase services and Firestore database initialization.
class FirebaseService {
  static final FirebaseFirestore db = FirebaseFirestore.instance;
  static final FirebaseAuth auth = FirebaseAuth.instance;

  /// Automatically populates Firestore with initial products, categories,
  /// brands, and orders if the database is currently empty.
  /// This ensures the app is immediately populated and ready for viva demo.
  static Future<void> seedInitialDataIfEmpty() async {
    try {
      final snapshot = await db.collection('products').limit(1).get();
      if (snapshot.docs.isNotEmpty) {
        // Database already has data, no seeding needed.
        return;
      }

      debugPrint('Seeding Firestore with initial PlyConnect data...');

      final batch = db.batch();

      // 1. Seed Categories
      for (final cat in SampleData.categories) {
        final docRef = db.collection('categories').doc('${cat['id']}');
        batch.set(docRef, {
          'id': cat['id'],
          'name': cat['name'],
          'description': cat['description'] ?? '',
          'image': 'assets/images/commercial.png',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 2. Seed Brands
      for (final brand in SampleData.brands) {
        final docRef = db.collection('brands').doc('${brand['id']}');
        batch.set(docRef, {
          'id': brand['id'],
          'name': brand['name'],
          'description': brand['description'] ?? '',
          'image': brand['image'] ?? 'assets/images/green_gold.png',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 3. Seed Products (with initial stock count)
      for (final prod in SampleData.products) {
        final docRef = db.collection('products').doc('${prod['id']}');
        final stockCount = prod['stock'] ?? 50;
        batch.set(docRef, {
          'id': prod['id'],
          'name': prod['name'],
          'brand': prod['brand'],
          'category': prod['category'],
          'thickness': prod['thickness'],
          'price': prod['price'],
          'feature': prod['feature'] ?? 'Durable',
          'image': prod['image'] ?? 'assets/images/club_prime.png',
          'description': prod['description'] ?? '',
          'stock': stockCount,
          'unit': 'Sheets',
          'threshold': 10,
          'status': stockCount == 0
              ? 'Out of Stock'
              : (stockCount <= 10 ? 'Low Stock' : 'In Stock'),
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 4. Seed Orders
      for (final ord in SampleData.orders) {
        final docRef = db.collection('orders').doc('${ord['id']}');
        batch.set(docRef, {
          'id': ord['id'],
          'orderId': ord['orderId'] ?? 'ORD-001',
          'userId': ord['userId'] ?? 'U001',
          'customerName': ord['customerName'] ?? 'Customer',
          'customerEmail': ord['customerEmail'] ?? '',
          'customerPhone': ord['customerPhone'] ?? '9876543210',
          'date': ord['date'] ?? '28 Sep 2026',
          'status': ord['status'] ?? 'Pending',
          'name': ord['name'],
          'brand': ord['brand'],
          'thickness': ord['thickness'],
          'quantity': ord['quantity'] ?? 1,
          'total': ord['total'] ?? 4000.0,
          'image': ord['image'] ?? 'assets/images/club_prime.png',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 5. Seed Customers
      for (final cust in SampleData.customers) {
        final docRef = db.collection('users').doc('${cust['id']}');
        batch.set(docRef, {
          'id': cust['id'],
          'name': cust['name'],
          'email': cust['email'],
          'mobile': cust['mobile'],
          'role': 'customer',
          'address': cust['address'] ??
              '123, 4th Floor, Hemkunt Tower, Nehru Place, New Delhi - 110019',
          'joined': cust['joined'] ?? 'Aug 2026',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 6. Seed Default Wishlist Items (for demo customer U001)
      for (final wish in SampleData.wishlist) {
        final docRef = db.collection('wishlist').doc('${wish['id']}');
        batch.set(docRef, {
          'id': wish['id'],
          'userId': 'U001',
          'productId': wish['productId'] ?? wish['id'],
          'name': wish['name'],
          'brand': wish['brand'],
          'category': wish['category'],
          'thickness': wish['thickness'],
          'price': wish['price'],
          'image': wish['image'] ?? 'assets/images/club_prime.png',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 7. Seed Admin Profile & Shop Info in `settings`
      batch.set(db.collection('settings').doc('admin_profile'), {
        'name': SampleData.adminUser['name'],
        'email': SampleData.adminUser['email'],
        'mobile': SampleData.adminUser['mobile'],
        'role': SampleData.adminUser['role'],
        'updatedAt': FieldValue.serverTimestamp(),
      });

      batch.set(db.collection('settings').doc('shop_info'), {
        'shopName': 'PlyConnect Timber & Plywood',
        'phone': '+91 98765 43210',
        'email': 'support@plyconnect.com',
        'address': '123, Timber Market, Nehru Place, New Delhi - 110019',
        'timings': 'Mon - Sat: 9:30 AM - 7:30 PM',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      await batch.commit();
      debugPrint('Firestore seeded successfully with PlyConnect sample data!');
    } catch (e) {
      debugPrint('Error seeding Firestore: $e');
    }
  }

  /// Syncs live Firestore collections into in-memory SampleData so all screens
  /// display live data without needing structural UI rewrites.
  static Future<void> syncAllFromFirestore() async {
    try {
      // Products
      final prodSnap = await db.collection('products').get();
      if (prodSnap.docs.isNotEmpty) {
        SampleData.products.clear();
        for (final doc in prodSnap.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          data['id'] = data['id'] ?? doc.id;
          SampleData.products.add(data);
        }
      }

      // Categories
      final catSnap = await db.collection('categories').get();
      if (catSnap.docs.isNotEmpty) {
        SampleData.categories.clear();
        for (final doc in catSnap.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          data['id'] = data['id'] ?? doc.id;
          SampleData.categories.add(data);
        }
      }

      // Brands
      final brandSnap = await db.collection('brands').get();
      if (brandSnap.docs.isNotEmpty) {
        SampleData.brands.clear();
        for (final doc in brandSnap.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          data['id'] = data['id'] ?? doc.id;
          SampleData.brands.add(data);
        }
      }

      // Orders
      final orderSnap = await db.collection('orders').get();
      if (orderSnap.docs.isNotEmpty) {
        SampleData.orders.clear();
        for (final doc in orderSnap.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          data['id'] = data['id'] ?? doc.id;
          SampleData.orders.add(data);
        }
      }

      // Customers
      final userSnap = await db.collection('users').get();
      if (userSnap.docs.isNotEmpty) {
        SampleData.customers.clear();
        for (final doc in userSnap.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          data['id'] = data['id'] ?? doc.id;
          SampleData.customers.add(data);
        }
      }

      // Wishlist
      final wishSnap = await db.collection('wishlist').get();
      if (wishSnap.docs.isNotEmpty) {
        SampleData.wishlist.clear();
        for (final doc in wishSnap.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          data['id'] = data['id'] ?? doc.id;
          SampleData.wishlist.add(data);
        }
      }

      // Admin Profile
      final adminSnap = await db.collection('settings').doc('admin_profile').get();
      if (adminSnap.exists && adminSnap.data() != null) {
        final data = adminSnap.data()!;
        SampleData.updateAdminProfile(
          name: data['name']?.toString(),
          email: data['email']?.toString(),
          mobile: data['mobile']?.toString(),
        );
      }
    } catch (e) {
      debugPrint('Error syncing data from Firestore: $e');
    }
  }
}
