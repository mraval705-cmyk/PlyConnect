/// Sample data for the whole app.
///
/// Right now nothing is connected to a server. Every screen reads from the
/// lists in this one file, so the app looks complete while it is still
/// running on sample values. When the database is added later, only these
/// lists need to be replaced by Firestore calls.
library;

class SampleData {
  // ---------------------------------------------------------------- products

  static final List<Map<String, dynamic>> products = [
    {
      'id': 'P001',
      'name': '18mm Commercial Ply',
      'brand': 'CENTURYPLY',
      'category': 'Commercial',
      'thickness': '18mm',
      'price': 120,
      'feature': 'Termite Resistant',
      'image': 'assets/images/commercial.png',
      'description':
          'Standard utility grade plywood for furniture and interior work.',
    },
    {
      'id': 'P002',
      'name': 'BWP Marine Ply',
      'brand': 'GREENPLY',
      'category': 'Marine',
      'thickness': '19mm',
      'price': 145,
      'feature': 'Waterproof',
      'image': 'assets/images/bwp_marine.png',
      'description':
          'Boiling Water Proof marine grade plywood for high moisture areas.',
    },
    {
      'id': 'P003',
      'name': 'Club Prime Board',
      'brand': 'CENTURYPLY',
      'category': 'Marine',
      'thickness': '19mm',
      'price': 155,
      'feature': 'Termite Proof',
      'image': 'assets/images/club_prime.png',
      'description': 'Premium marine plywood with lifetime termite resistance.',
    },
    {
      'id': 'P004',
      'name': 'HDHMR Board',
      'brand': 'ACTION TESA',
      'category': 'HDHMR',
      'thickness': '12mm',
      'price': 88,
      'feature': 'Moisture Resistant',
      'image': 'assets/images/hdhmr.png',
      'description':
          'High density moisture resistant board for wet area furniture.',
    },
    {
      'id': 'P005',
      'name': 'Premium Birch Ply',
      'brand': 'SARDA PLYWOOD',
      'category': 'Birch',
      'thickness': '16mm',
      'price': 210,
      'feature': 'Multi-layer',
      'image': 'assets/images/birch.png',
      'description':
          'Fine finish imported birch plywood used for premium furniture.',
    },
    {
      'id': 'P006',
      'name': 'Green Gold BWP',
      'brand': 'GREENPLY',
      'category': 'Marine',
      'thickness': '18mm',
      'price': 138,
      'feature': 'Boiling Water Proof',
      'image': 'assets/images/green_gold.png',
      'description':
          'Reliable BWP plywood with a smooth, sanded face for all jobs.',
    },
    {
      'id': 'P007',
      'name': 'Decorative Lacquer Ply',
      'brand': 'KITPLY',
      'category': 'Decorative',
      'thickness': '12mm',
      'price': 165,
      'feature': 'Lacquer Finished',
      'image': 'assets/images/birch.png',
      'description':
          'Pre-finished decorative plywood for furniture and wall panels.',
    },
    {
      'id': 'P008',
      'name': 'Blockboard Standard',
      'brand': 'ACTION TESA',
      'category': 'Blockboard',
      'thickness': '18mm',
      'price': 95,
      'feature': 'Core Block',
      'image': 'assets/images/commercial.png',
      'description':
          'Blockboard with a solid core, used for doors and shelving.',
    },
    {
      'id': 'P009',
      'name': 'Natural Teak Veneer',
      'brand': 'SARDA PLYWOOD',
      'category': 'Veneers',
      'thickness': '6mm',
      'price': 72,
      'feature': 'Natural Grain',
      'image': 'assets/images/club_prime.png',
      'description': 'Natural wood veneer for surface finishing on plywood.',
    },
  ];

  // -------------------------------------------------------------- categories

  static final List<Map<String, dynamic>> categories = [
    {
      'id': 'C001',
      'name': 'MR Grade',
      'description': 'Moisture Resistant grade plywood',
    },
    {
      'id': 'C002',
      'name': 'BWR Grade',
      'description': 'Boiling Water Resistant grade',
    },
    {
      'id': 'C003',
      'name': 'BWP Grade',
      'description': 'Boiling Water Proof marine grade',
    },
    {
      'id': 'C004',
      'name': 'Commercial Plywood',
      'description': 'Standard utility grade plywood',
    },
  ];

  // ------------------------------------------------------------------ brands

  static final List<Map<String, dynamic>> brands = [
    {
      'id': 'B001',
      'name': 'Greenply',
      'description':
          'Premium quality plywood and veneers with eco-friendly certifications.',
      'image': 'assets/images/green_gold.png',
    },
    {
      'id': 'B002',
      'name': 'CenturyPly',
      'description':
          'Industry leader in durable plywood, laminates and decorative veneers.',
      'image': 'assets/images/bwp_marine.png',
    },
    {
      'id': 'B003',
      'name': 'Kitply',
      'description':
          'Heritage brand known for high-grade marine plywood and industrial work.',
      'image': 'assets/images/marine.png',
    },
    {
      'id': 'B004',
      'name': 'Austin Plywood',
      'description':
          'Specialized hardwood plywood and architectural veneers for interiors.',
      'image': 'assets/images/birch.png',
    },
  ];

  // ------------------------------------------------------------------ orders

  static final List<Map<String, dynamic>> orders = [
    {
      'id': 'O001',
      'orderId': 'ORD-98765',
      'userId': 'U001',
      'customerName': 'Arjun Sharma',
      'customerEmail': 'arjun.sharma@email.com',
      'customerPhone': '9876543210',
      'date': '28 Sep 2026',
      'status': 'Delivered',
      'name': 'Club Prime Board',
      'brand': 'CENTURYPLY',
      'thickness': '19mm',
      'quantity': 1,
      'total': 4960.0,
      'image': 'assets/images/club_prime.png',
    },
    {
      'id': 'O002',
      'orderId': 'ORD-98766',
      'userId': 'U002',
      'customerName': 'Priya Verma',
      'customerEmail': 'priya.verma@email.com',
      'customerPhone': '9811122334',
      'date': '29 Sep 2026',
      'status': 'Pending',
      'name': 'BWP Marine Ply',
      'brand': 'GREENPLY',
      'thickness': '19mm',
      'quantity': 2,
      'total': 9280.0,
      'image': 'assets/images/bwp_marine.png',
    },
    {
      'id': 'O003',
      'orderId': 'ORD-98767',
      'userId': 'U003',
      'customerName': 'Rahul Singh',
      'customerEmail': 'rahul.singh@email.com',
      'customerPhone': '9123456789',
      'date': '30 Sep 2026',
      'status': 'Processing',
      'name': 'Premium Birch Ply',
      'brand': 'SARDA PLYWOOD',
      'thickness': '16mm',
      'quantity': 3,
      'total': 20160.0,
      'image': 'assets/images/birch.png',
    },
    {
      'id': 'O004',
      'orderId': 'ORD-98768',
      'userId': 'U001',
      'customerName': 'Arjun Sharma',
      'customerEmail': 'arjun.sharma@email.com',
      'customerPhone': '9876543210',
      'date': '01 Oct 2026',
      'status': 'Confirmed',
      'name': 'HDHMR Board',
      'brand': 'ACTION TESA',
      'thickness': '12mm',
      'quantity': 4,
      'total': 11264.0,
      'image': 'assets/images/hdhmr.png',
    },
  ];

  // ----------------------------------------------------------------- customers

  static final List<Map<String, dynamic>> customers = [
    {
      'id': 'U001',
      'name': 'Arjun Sharma',
      'email': 'arjun.sharma@email.com',
      'mobile': '9876543210',
      'joined': 'Aug 2026',
    },
    {
      'id': 'U002',
      'name': 'Priya Verma',
      'email': 'priya.verma@email.com',
      'mobile': '9811122334',
      'joined': 'Sep 2026',
    },
    {
      'id': 'U003',
      'name': 'Rahul Singh',
      'email': 'rahul.singh@email.com',
      'mobile': '9123456789',
      'joined': 'Jul 2026',
    },
    {
      'id': 'U004',
      'name': 'Neha Gupta',
      'email': 'neha.gupta@email.com',
      'mobile': '9988766554',
      'joined': 'Oct 2026',
    },
  ];

  // ------------------------------------------------------------------- stock

  static final List<Map<String, dynamic>> stock = [
    {
      'id': 'S001',
      'name': '18mm Commercial Ply',
      'brand': 'CENTURYPLY',
      'stock': 120,
      'unit': 'Sheets',
      'status': 'In Stock',
    },
    {
      'id': 'S002',
      'name': 'BWP Marine Ply',
      'brand': 'GREENPLY',
      'stock': 45,
      'unit': 'Sheets',
      'status': 'In Stock',
    },
    {
      'id': 'S003',
      'name': 'Club Prime Board',
      'brand': 'CENTURYPLY',
      'stock': 8,
      'unit': 'Sheets',
      'status': 'Low Stock',
    },
    {
      'id': 'S004',
      'name': 'HDHMR Board',
      'brand': 'ACTION TESA',
      'stock': 0,
      'unit': 'Sheets',
      'status': 'Out of Stock',
    },
    {
      'id': 'S005',
      'name': 'Premium Birch Ply',
      'brand': 'SARDA PLYWOOD',
      'stock': 14,
      'unit': 'Sheets',
      'status': 'Low Stock',
    },
  ];

  // ---------------------------------------------------------------- wishlist

  static final List<Map<String, dynamic>> wishlist = [
    {
      'id': 'W001',
      'name': 'Club Prime Board',
      'brand': 'CENTURYPLY',
      'category': 'Marine',
      'thickness': '19mm',
      'price': 155,
      'image': 'assets/images/club_prime.png',
    },
    {
      'id': 'W002',
      'name': 'Premium Birch Ply',
      'brand': 'SARDA PLYWOOD',
      'category': 'Birch',
      'thickness': '16mm',
      'price': 210,
      'image': 'assets/images/birch.png',
    },
    {
      'id': 'W003',
      'name': 'Green Gold BWP',
      'brand': 'GREENPLY',
      'category': 'Marine',
      'thickness': '18mm',
      'price': 138,
      'image': 'assets/images/green_gold.png',
    },
  ];

  // ------------------------------------------------------------- user session

  /// Whether a customer is actively logged in, or browsing as Guest.
  static bool isLoggedIn = false;

  /// Current session role: 'guest', 'customer', or 'admin'.
  static String loggedInRole = 'guest';

  /// The active signed-in customer.
  static final Map<String, dynamic> currentUser = {
    'id': 'U001',
    'name': 'Arjun Sharma',
    'email': 'arjun.sharma@email.com',
    'mobile': '9876543210',
    'address':
        '123, 4th Floor, Hemkunt Tower, Nehru Place,\nNew Delhi - 110019',
  };

  static String get nameText => '${currentUser['name'] ?? ''}';

  static String get emailText => '${currentUser['email'] ?? ''}';

  static String get mobileText => '${currentUser['mobile'] ?? ''}';

  static String get addressText => '${currentUser['address'] ?? ''}';

  static void updateProfile({
    String? name,
    String? email,
    String? mobile,
    String? address,
  }) {
    final oldEmail = currentUser['email']?.toString().toLowerCase();
    if (name != null && name.isNotEmpty) currentUser['name'] = name;
    if (email != null && email.isNotEmpty) currentUser['email'] = email;
    if (mobile != null && mobile.isNotEmpty) currentUser['mobile'] = mobile;
    if (address != null && address.isNotEmpty) currentUser['address'] = address;

    for (final c in customers) {
      if ('${c['email']}'.toLowerCase() == oldEmail ||
          '${c['id']}' == '${currentUser['id']}') {
        if (name != null && name.isNotEmpty) c['name'] = name;
        if (email != null && email.isNotEmpty) c['email'] = email;
        if (mobile != null && mobile.isNotEmpty) c['mobile'] = mobile;
        if (address != null && address.isNotEmpty) c['address'] = address;
        break;
      }
    }
  }

  // ------------------------------------------------------------- admin user

  /// The signed-in admin / shop owner.
  static final Map<String, dynamic> adminUser = {
    'name': 'Rajesh Kumar',
    'email': 'admin@plyconnect.com',
    'mobile': '9876543210',
    'role': 'SHOP OWNER & ADMINISTRATOR',
  };

  static void updateAdminProfile({
    String? name,
    String? email,
    String? mobile,
  }) {
    if (name != null) adminUser['name'] = name;
    if (email != null) adminUser['email'] = email;
    if (mobile != null) adminUser['mobile'] = mobile;
  }

  /// Products of one brand, used by the brand page.
  static List<Map<String, dynamic>> productsOfBrand(String brand) {
    return products.where((item) {
      return '${item['brand']}'.toLowerCase() == brand.toLowerCase();
    }).toList();
  }

  /// Orders of one customer, matching by userId, email, phone or name.
  static List<Map<String, dynamic>> ordersOfUser(String identifier) {
    final clean = identifier.trim().toLowerCase();
    if (clean.isEmpty) return [];

    return orders.where((order) {
      final uId = '${order['userId'] ?? ''}'.toLowerCase();
      final email = '${order['customerEmail'] ?? ''}'.toLowerCase();
      final name = '${order['customerName'] ?? ''}'.toLowerCase();
      final phone = '${order['customerPhone'] ?? ''}'.toLowerCase();
      return uId == clean || email == clean || name == clean || phone == clean;
    }).toList();
  }
}
