import 'package:flutter/material.dart';
import '../components/guest_page.dart';
import '../login.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import '../services/order_service.dart';
import 'order_success.dart';

class PaymentPage extends StatefulWidget {
  final int quantity;
  final Map<String, dynamic>? product;
  final double? totalAmount;
  final String? deliveryAddress;

  const PaymentPage({
    super.key,
    this.quantity = 1,
    this.product,
    this.totalAmount,
    this.deliveryAddress,
  }) : assert(quantity > 0);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String paymentMethod = 'Cash on Delivery';
  bool isPlacingOrder = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> confirmOrder() async {
    if (paymentMethod == 'Razorpay') {
      showMessage(
        'Online Gateway (Razorpay) requires Merchant Key. Please select Cash on Delivery to place demo order.',
      );
      return;
    }

    // If browsing as guest, require customer login before confirming order
    if (!SampleData.isLoggedIn) {
      showDialog(
        context: context,
        builder: (dialogCtx) {
          return AlertDialog(
            backgroundColor: ColorResources.background,
            title: const Text('Login Required'),
            content: const Text(
              'Please log in or create an account with your name and email so your order is saved under your account and you can track it.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogCtx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginPage(),
                    ),
                  ).then((_) {
                    if (mounted) setState(() {});
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorResources.primary,
                  foregroundColor: ColorResources.white,
                ),
                child: const Text('Login / Sign Up'),
              ),
            ],
          );
        },
      );
      return;
    }

    setState(() {
      isPlacingOrder = true;
    });

    try {
      final customerName =
          SampleData.nameText.isNotEmpty ? SampleData.nameText : 'Customer';
      final customerPhone =
          SampleData.mobileText.isNotEmpty ? SampleData.mobileText : '9876543210';
      final customerEmail =
          SampleData.emailText.isNotEmpty ? SampleData.emailText : 'customer@email.com';
      final customerUid =
          '${SampleData.currentUser['id'] ?? 'U${DateTime.now().millisecondsSinceEpoch}'}';

      final productName =
          '${widget.product?['name'] ?? 'Club Prime Plywood'}';
      final productBrand = '${widget.product?['brand'] ?? 'CenturyPly'}';
      final productThickness = '${widget.product?['thickness'] ?? '19mm'}';
      final productImage =
          '${widget.product?['image'] ?? 'assets/images/payment_product.png'}';
      final total = widget.totalAmount ?? (4640.0 * widget.quantity);
      final deliveryAddr = (widget.deliveryAddress != null &&
              widget.deliveryAddress!.isNotEmpty)
          ? widget.deliveryAddress!
          : SampleData.addressText;

      final newOrder = <String, dynamic>{
        'orderId': 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        'userId': customerUid,
        'customerName': customerName,
        'customerPhone': customerPhone,
        'customerEmail': customerEmail,
        'deliveryAddress': deliveryAddr,
        'name': productName,
        'brand': productBrand,
        'thickness': productThickness,
        'quantity': widget.quantity,
        'total': total,
        'payment': paymentMethod,
        'status': 'Pending',
        'date': 'Today',
        'image': productImage,
      };

      await OrderService.placeOrder(newOrder).catchError((e) {
        debugPrint('Firestore place order error: $e');
        return '';
      });

      SampleData.orders.insert(0, newOrder);

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OrderSuccessPage(order: newOrder),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isPlacingOrder = false;
        });
      }
    }
  }

  Widget paymentOption(String title, IconData icon) {
    final selected = paymentMethod == title;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: ColorResources.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? ColorResources.primary : ColorResources.border,
          width: selected ? 2 : 1,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Icon(icon, color: ColorResources.primary),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: ColorResources.heading,
          ),
        ),
        subtitle: title == 'Cash on Delivery'
            ? const Text(
                'RECOMMENDED (Instant Order & Stock Deduction)',
                style: TextStyle(
                  fontSize: 10,
                  color: ColorResources.lightText,
                ),
              )
            : const Text(
                'Online Gateway Option',
                style: TextStyle(
                  fontSize: 11,
                  color: ColorResources.lightText,
                ),
              ),
        trailing: Icon(
          selected
              ? Icons.radio_button_checked
              : Icons.radio_button_unchecked,
          color: ColorResources.primary,
        ),
        onTap: () {
          setState(() {
            paymentMethod = title;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = 4640 * widget.quantity;
    final customerName = SampleData.isLoggedIn
        ? SampleData.nameText
        : 'Guest (Login required to confirm)';

    return GuestPage(
      title: 'Payment Method',
      selectedIndex: 3,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'ORDER SUMMARY',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: ColorResources.lightText,
                  ),
                ),
                Text(
                  customerName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: ColorResources.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorResources.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ColorResources.border),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/payment_product.png',
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Club Prime Plywood',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: ColorResources.heading,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Quantity: ${widget.quantity} '
                          '${widget.quantity == 1 ? 'Sheet' : 'Sheets'}',
                          style: const TextStyle(color: ColorResources.lightText),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '₹${total.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: ColorResources.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              'SELECT PAYMENT OPTION',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: ColorResources.lightText,
              ),
            ),

            const SizedBox(height: 16),

            paymentOption(
              'Cash on Delivery',
              Icons.payments_outlined,
            ),

            paymentOption(
              'Razorpay',
              Icons.credit_card,
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: ColorResources.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ColorResources.border),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Total Amount',
                          style: TextStyle(color: ColorResources.text),
                        ),
                      ),
                      Text(
                        '₹${total.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: ColorResources.primary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Payment Mode',
                          style: TextStyle(color: ColorResources.text),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          paymentMethod,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: ColorResources.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: isPlacingOrder ? null : confirmOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorResources.primary,
                foregroundColor: ColorResources.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: isPlacingOrder
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        color: ColorResources.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text('Confirm Order'),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: ColorResources.primary,
                side: const BorderSide(color: ColorResources.border),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Back'),
            ),

            const SizedBox(height: 16),

            const Text(
              'Orders are saved to database and deduct stock automatically.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: ColorResources.lightText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
