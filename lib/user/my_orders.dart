import 'package:flutter/material.dart';
import '../components/admin/stat_card.dart';
import '../components/guest_page.dart';
import '../guest/browse_products.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import '../services/order_service.dart';

class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({super.key});

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage> {
  String search = '';
  String selectedStatus = 'All';

  final statuses = [
    'All',
    'Pending',
    'Confirmed',
    'Processing',
    'Delivered',
  ];

  final List<Map<String, dynamic>> orders =
      List<Map<String, dynamic>>.from(SampleData.orders);

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    try {
      final list = await OrderService.getOrders();
      if (list.isNotEmpty && mounted) {
        setState(() {
          orders.clear();
          orders.addAll(list);
        });
      }
    } catch (e) {
      debugPrint('Load my orders error: $e');
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Color statusColor(String status) {
    if (status == 'Pending') return ColorResources.warning;
    if (status == 'Confirmed') return ColorResources.info;
    if (status == 'Delivered') return ColorResources.success;
    return ColorResources.primary;
  }

  Widget orderCard(Map<String, dynamic> order) {
    final quantity = order['quantity'];
    final status = '${order['status']}';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorResources.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorResources.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '#${order['orderId']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: ColorResources.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${order['date']}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: ColorResources.text,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: ColorResources.background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: ColorResources.border),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: statusColor(status),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Divider(color: ColorResources.border),
          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  order['image'] ?? 'assets/images/club_prime.png',
                  width: 80,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${order['name']}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: ColorResources.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${order['brand']} • ${order['thickness']}',
                      style: const TextStyle(color: ColorResources.text),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Qty: $quantity ${quantity == 1 ? 'Sheet' : 'Sheets'}',
                      style: const TextStyle(color: ColorResources.text),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '₹${order['total']}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: ColorResources.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    showMessage('Order Status: $status. Tracking ID is active.');
                  },
                  child: const Text('Track Order'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    showMessage('Invoice for #${order['orderId']} ready.');
                  },
                  child: const Text('Download Invoice'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentEmail = SampleData.emailText.trim().toLowerCase();
    final currentPhone = SampleData.mobileText.trim();
    final currentUid = '${SampleData.currentUser['id'] ?? ''}'.trim().toLowerCase();
    final currentName = SampleData.nameText.trim().toLowerCase();

    // Filter orders specifically for the logged-in customer.
    // If browsing as guest, show demo sample orders.
    final userOrders = SampleData.isLoggedIn
        ? orders.where((order) {
            final oEmail = '${order['customerEmail'] ?? ''}'.trim().toLowerCase();
            final oPhone = '${order['customerPhone'] ?? ''}'.trim();
            final oUid = '${order['userId'] ?? ''}'.trim().toLowerCase();
            final oName = '${order['customerName'] ?? ''}'.trim().toLowerCase();
            return (currentEmail.isNotEmpty && oEmail == currentEmail) ||
                   (currentPhone.isNotEmpty && oPhone == currentPhone) ||
                   (currentUid.isNotEmpty && oUid == currentUid) ||
                   (currentName.isNotEmpty && oName == currentName);
          }).toList()
        : orders;

    final visible = userOrders.where((order) {
      final orderId = '${order['orderId']}'.toLowerCase();
      final status = '${order['status']}';

      final matchesSearch = orderId.contains(search);
      final matchesStatus = selectedStatus == 'All' || status == selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();

    int countWithStatus(String status) {
      return userOrders.where((order) {
        return order['status'] == status;
      }).length;
    }

    return GuestPage(
      title: 'My Orders',
      selectedIndex: 3,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'TOTAL',
                  value: '${userOrders.length}',
                  icon: Icons.receipt_long_outlined,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatCard(
                  label: 'PENDING',
                  value: '${countWithStatus('Pending')}',
                  icon: Icons.pending_actions_outlined,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: StatCard(
                  label: 'DELIVERED',
                  value: '${countWithStatus('Delivered')}',
                  icon: Icons.check_circle_outline,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          TextField(
            decoration: const InputDecoration(
              hintText: 'Search by Order ID',
              prefixIcon: Icon(Icons.search, color: ColorResources.primary),
            ),
            onChanged: (value) {
              setState(() {
                search = value.trim().toLowerCase();
              });
            },
          ),

          const SizedBox(height: 16),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: statuses.map((status) {
                final selected = selectedStatus == status;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(status),
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: ColorResources.primary,
                    backgroundColor: ColorResources.white,
                    labelStyle: TextStyle(
                      color: selected
                          ? ColorResources.white
                          : ColorResources.primary,
                    ),
                    onSelected: (value) {
                      setState(() {
                        selectedStatus = status;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          if (userOrders.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
              child: Column(
                children: [
                  const Icon(
                    Icons.shopping_bag_outlined,
                    size: 64,
                    color: ColorResources.lightText,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No orders placed yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ColorResources.heading,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Browse our premium plywood selection and place your first order!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: ColorResources.text),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BrowseProductsPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorResources.primary,
                      foregroundColor: ColorResources.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text('Browse Products'),
                  ),
                ],
              ),
            )
          else if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Text(
                'No matching orders for selected status.',
                textAlign: TextAlign.center,
                style: TextStyle(color: ColorResources.text),
              ),
            ),

          ...visible.map(orderCard),
        ],
      ),
    );
  }
}
