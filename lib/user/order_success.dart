import 'package:flutter/material.dart';
import '../components/guest_page.dart';
import '../guest/browse_products.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import 'my_orders.dart';

class OrderSuccessPage extends StatelessWidget {
  final Map<String, dynamic>? order;

  const OrderSuccessPage({super.key, this.order});

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: ColorResources.text),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: ColorResources.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showInvoiceDialog(
    BuildContext context, {
    required String orderId,
    required String productName,
    required String brand,
    required String thickness,
    required int quantity,
    required double total,
    required String paymentMethod,
    required String orderDate,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required String deliveryAddress,
  }) {
    final unitSheetPrice = quantity > 0 ? total / quantity : total;
    final subtotal = total / 1.18;
    final gst = total - subtotal;

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return Dialog(
          backgroundColor: ColorResources.white,
          insetPadding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TAX INVOICE',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: ColorResources.primary,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'PlyConnect Timber & Plywood',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: ColorResources.heading,
                            ),
                          ),
                          Text(
                            '123, Timber Market, Nehru Place, New Delhi',
                            style: TextStyle(
                              fontSize: 11,
                              color: ColorResources.lightText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close invoice',
                      onPressed: () => Navigator.pop(dialogCtx),
                      icon: const Icon(Icons.close, color: ColorResources.primary),
                    ),
                  ],
                ),

                const Divider(height: 24, color: ColorResources.border),

                detailRow('Invoice No.', 'INV-$orderId'),
                detailRow('Order ID', '#$orderId'),
                detailRow('Order Date', orderDate),
                detailRow('Payment Mode', paymentMethod),

                const Divider(height: 24, color: ColorResources.border),

                const Text(
                  'Billed & Shipped To',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: ColorResources.heading,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  customerName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: ColorResources.primary,
                  ),
                ),
                if (customerPhone.isNotEmpty)
                  Text(
                    'Phone: $customerPhone',
                    style: const TextStyle(fontSize: 12, color: ColorResources.text),
                  ),
                if (customerEmail.isNotEmpty)
                  Text(
                    'Email: $customerEmail',
                    style: const TextStyle(fontSize: 12, color: ColorResources.text),
                  ),
                if (deliveryAddress.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    deliveryAddress,
                    style: const TextStyle(fontSize: 12, color: ColorResources.text),
                  ),
                ],

                const Divider(height: 24, color: ColorResources.border),

                const Text(
                  'Item Details',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: ColorResources.heading,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: ColorResources.background,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: ColorResources.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: ColorResources.heading,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$brand • $thickness • $quantity ${quantity == 1 ? 'Sheet' : 'Sheets'} × ₹${unitSheetPrice.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 12, color: ColorResources.text),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                detailRow('Taxable Value', '₹${subtotal.toStringAsFixed(2)}'),
                detailRow('GST (18% incl.)', '₹${gst.toStringAsFixed(2)}'),
                const Divider(color: ColorResources.border),
                detailRow('Grand Total', '₹${total.toStringAsFixed(2)}'),

                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorResources.primary,
                    foregroundColor: ColorResources.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Close Invoice'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = order ?? const <String, dynamic>{};
    final orderId = '${data['orderId'] ?? 'ORD-98765'}';
    final productName = '${data['name'] ?? 'Club Prime Plywood'}';
    final brand = '${data['brand'] ?? 'CenturyPly'}';
    final thickness = '${data['thickness'] ?? '19mm'}';
    final quantity = (data['quantity'] is num)
        ? (data['quantity'] as num).toInt()
        : (int.tryParse('${data['quantity'] ?? 1}') ?? 1);
    final total = (data['total'] is num)
        ? (data['total'] as num).toDouble()
        : (double.tryParse('${data['total'] ?? 4640.0}') ?? 4640.0);
    final paymentMethod = '${data['payment'] ?? 'Cash on Delivery'}';
    final orderDate = '${data['date'] ?? 'Today'}';
    final image = '${data['image'] ?? 'assets/images/club_prime.png'}';
    final customerName =
        '${data['customerName'] ?? (SampleData.nameText.isNotEmpty ? SampleData.nameText : 'Customer')}';
    final customerPhone =
        '${data['customerPhone'] ?? SampleData.mobileText}';
    final customerEmail =
        '${data['customerEmail'] ?? SampleData.emailText}';
    final deliveryAddress =
        '${data['deliveryAddress'] ?? SampleData.addressText}';

    return GuestPage(
      title: 'Order Successful',
      selectedIndex: 3,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),

            const Icon(
              Icons.check_circle,
              size: 76,
              color: ColorResources.primary,
            ),

            const SizedBox(height: 20),

            const Text(
              'Order Placed Successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: ColorResources.heading,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Thank you for your order. Your order '
              'has been successfully placed.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: ColorResources.text,
              ),
            ),

            const SizedBox(height: 32),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorResources.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ColorResources.border),
              ),
              child: Column(
                children: [
                  detailRow('ORDER ID', '#$orderId'),
                  const Divider(color: ColorResources.border),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          image,
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              productName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: ColorResources.heading,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$quantity ${quantity == 1 ? 'Sheet' : 'Sheets'}',
                              style: const TextStyle(color: ColorResources.text),
                            ),
                            const SizedBox(height: 6),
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
                  const SizedBox(height: 20),
                  detailRow('Payment Method', paymentMethod),
                  detailRow('Order Date', orderDate),
                  detailRow('Estimated Delivery', 'Within 3-5 Business Days'),
                ],
              ),
            ),

            const SizedBox(height: 28),

            ElevatedButton.icon(
              onPressed: () {
                _showInvoiceDialog(
                  context,
                  orderId: orderId,
                  productName: productName,
                  brand: brand,
                  thickness: thickness,
                  quantity: quantity,
                  total: total,
                  paymentMethod: paymentMethod,
                  orderDate: orderDate,
                  customerName: customerName,
                  customerPhone: customerPhone,
                  customerEmail: customerEmail,
                  deliveryAddress: deliveryAddress,
                );
              },
              icon: const Icon(Icons.receipt_long_outlined),
              label: const Text('View Invoice'),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorResources.button,
                foregroundColor: ColorResources.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyOrdersPage(),
                  ),
                );
              },
              icon: const Icon(Icons.local_shipping_outlined),
              label: const Text('My Orders'),
              style: OutlinedButton.styleFrom(
                foregroundColor: ColorResources.primary,
                side: const BorderSide(color: ColorResources.primary),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BrowseProductsPage(),
                  ),
                );
              },
              child: const Text(
                'Continue Shopping',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: ColorResources.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
