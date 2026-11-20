import 'package:flutter/material.dart';
import '../components/admin/loading_ring.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import '../services/firebase_service.dart';
import 'customer_details.dart';

class ManageCustomersPage extends StatefulWidget {
  const ManageCustomersPage({super.key});

  @override
  State<ManageCustomersPage> createState() => _ManageCustomersPageState();
}

class _ManageCustomersPageState extends State<ManageCustomersPage> {
  String search = '';

  final List<Map<String, dynamic>> customers = List<Map<String, dynamic>>.from(
    SampleData.customers,
  );

  @override
  void initState() {
    super.initState();
    data = loadCustomers();
  }

  String initialOf(String name) {
    if (name.isEmpty) return '?';
    return name[0].toUpperCase();
  }

  /// How many orders belong to this customer, worked out with where.
  int orderCountOf(String userId) {
    return SampleData.orders.where((order) {
      return order['userId'] == userId;
    }).length;
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<List<Map<String, dynamic>>>? data;

  /// Fetches customers from Cloud Firestore with fallback to local sample data.
  Future<List<Map<String, dynamic>>> loadCustomers() async {
    try {
      final snap = await FirebaseService.db.collection('users').get();
      if (snap.docs.isNotEmpty) {
        customers.clear();
        for (final doc in snap.docs) {
          final d = Map<String, dynamic>.from(doc.data());
          d['id'] = d['id'] ?? doc.id;
          customers.add(d);
        }
      }
    } catch (e) {
      debugPrint('Firestore customer query error: $e');
    }
    return customers;
  }

  /// Called by RefreshIndicator when the list is pulled down.
  Future<void> reload() async {
    setState(() {
      data = loadCustomers();
    });

    await data;
    showMessage('Customer list refreshed.');
  }

  Widget customerCard(Map<String, dynamic> customer) {
    final userId = '${customer['id']}';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: ColorResources.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorResources.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CustomerDetailsPage(
                name: '${customer['name']}',
                email: '${customer['email']}',
                mobile: '${customer['mobile']}',
                userId: userId,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ColorResources.background,
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorResources.border),
                ),
                child: Text(
                  initialOf('${customer['name']}'),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: ColorResources.primary,
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${customer['name']}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: ColorResources.heading,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${customer['email']}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: ColorResources.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '+91 ${customer['mobile']}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: ColorResources.lightText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: ColorResources.background,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '${orderCountOf(userId)} Orders • Tap for details',
                        style: const TextStyle(
                          fontSize: 11,
                          color: ColorResources.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                tooltip: 'Call customer',
                onPressed: () {
                  showMessage('Calling +91 ${customer['mobile']} (Demo)');
                },
                icon: const Icon(
                  Icons.call_outlined,
                  color: ColorResources.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = customers.where((customer) {
      final name = '${customer['name']}'.toLowerCase();
      final email = '${customer['email']}'.toLowerCase();
      final mobile = '${customer['mobile']}';
      return name.contains(search) ||
          email.contains(search) ||
          mobile.contains(search);
    }).toList();

    return Scaffold(
      backgroundColor: ColorResources.background,
      appBar: AppBar(
        title: const Text('Manage Customers'),
        backgroundColor: ColorResources.background,
        foregroundColor: ColorResources.primary,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorResources.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorResources.border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.people_outline,
                    color: ColorResources.primary,
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${customers.length}',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: ColorResources.primary,
                          ),
                        ),
                        const Text(
                          'Total Customers',
                          style: TextStyle(color: ColorResources.text),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search Customer',
                  prefixIcon: Icon(Icons.search, color: ColorResources.primary),
                ),
                onChanged: (value) {
                  setState(() {
                    search = value.trim().toLowerCase();
                  });
                },
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: data,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: LoadingRing());
                  }

                  final list = snapshot.data ?? customers;
                  final cards = visible.isEmpty
                      ? const [
                          Padding(
                            padding: EdgeInsets.only(top: 60),
                            child: Center(
                              child: Text(
                                'No customer found.',
                                style: TextStyle(color: ColorResources.text),
                              ),
                            ),
                          ),
                        ]
                      : list
                            .where(
                              (item) => visible.any(
                                (shown) => shown['id'] == item['id'],
                              ),
                            )
                            .map(customerCard)
                            .toList();

                  return RefreshIndicator(
                    onRefresh: reload,
                    color: ColorResources.primary,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: cards,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Scaffold
// ├── AppBar
// │   └── Text ('Manage Customers')
// └── body: SafeArea
//     └── Column
//         ├── Padding
//         │   └── Column
//         │       ├── Container (Summary Metric Card)
//         │       │   └── Row
//         │       │       ├── Icon (people)
//         │       │       └── Column
//         │       │           ├── Text ('CUSTOMERS')
//         │       │           └── Text (Total count)
//         │       ├── SizedBox
//         │       └── TextField (Search customer)
//         ├── SizedBox
//         └── Expanded
//             └── FutureBuilder
//                 └── RefreshIndicator
//                     └── ListView.builder
//                         └── InkWell
//                             └── Container (Customer Card)
//                                 └── Row
//                                     ├── Container (Initial Avatar)
//                                     │   └── Text (Letter)
//                                     ├── SizedBox
//                                     ├── Expanded
//                                     │   └── Column
//                                     │       ├── Text (Customer name)
//                                     │       ├── Text (Email)
//                                     │       └── Text (Mobile)
//                                     ├── Container (Order count badge)
//                                     │   └── Text ('X orders')
//                                     └── IconButton
//                                         └── Icon (phone)
