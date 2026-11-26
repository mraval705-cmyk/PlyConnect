import 'package:flutter/material.dart';
import '../login.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import '../services/wishlist_service.dart';
import '../user/my_orders.dart';
import '../user/my_profile.dart';
import '../user/order_summary.dart';
import '../user/wishlist.dart';
import 'browse_products.dart';
import 'contact_shop.dart';
import 'home.dart';
import 'select_product.dart';

class ProductDetailsPage extends StatefulWidget {
  final Map<String, String> product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  bool isSaved = false;

  @override
  void initState() {
    super.initState();
    _checkWishlist();
  }

  String get _productKey =>
      widget.product['id'] ?? widget.product['name'] ?? 'product';

  Future<void> _checkWishlist() async {
    if (!SampleData.isLoggedIn) return;
    final saved = await WishlistService.isWishlisted(_productKey);
    if (mounted) {
      setState(() {
        isSaved = saved;
      });
    }
  }

  void openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  void openLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    ).then((_) {
      if (mounted) {
        setState(() {});
        _checkWishlist();
      }
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> toggleWishlist() async {
    if (!SampleData.isLoggedIn) {
      showMessage('Please log in to save products.');
      openLogin();
      return;
    }

    if (isSaved) {
      await WishlistService.removeFromWishlist(_productKey);
      if (!mounted) return;
      setState(() => isSaved = false);
      showMessage('${widget.product['name']} removed from wishlist.');
    } else {
      final rawPrice = '${widget.product['price'] ?? '0'}'
          .replaceAll(RegExp(r'[^0-9.]'), '');
      final parsedPrice = num.tryParse(rawPrice) ?? 0;
      await WishlistService.addToWishlist({
        'id': _productKey,
        'name': widget.product['name'] ?? '',
        'brand': widget.product['brand'] ?? '',
        'category': widget.product['category'] ?? '',
        'thickness': widget.product['thickness'] ?? '',
        'price': parsedPrice,
        'image': widget.product['image'] ?? 'assets/images/club_prime.png',
      });
      if (!mounted) return;
      setState(() => isSaved = true);
      showMessage('${widget.product['name']} saved to your wishlist.');
    }
  }

  Widget specification(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: ColorResources.text),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: ColorResources.heading,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = SampleData.isLoggedIn;
    final product = widget.product;

    return Scaffold(
      backgroundColor: ColorResources.background,
      appBar: AppBar(
        title: const Text('Product Details'),
        backgroundColor: ColorResources.background,
        foregroundColor: ColorResources.primary,
        actions: [
          IconButton(
            tooltip: isSaved ? 'Remove from wishlist' : 'Save product',
            icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border),
            onPressed: toggleWishlist,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                product['image'] ?? 'assets/images/club_prime.png',
                height: 240,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              '${product['brand']}',
              style: const TextStyle(
                fontSize: 12,
                letterSpacing: 1,
                color: ColorResources.lightText,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '${product['name']}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ColorResources.heading,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '${product['category']} Plywood',
              style: const TextStyle(fontSize: 16, color: ColorResources.text),
            ),

            const SizedBox(height: 16),

            Text(
              '${product['price']}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ColorResources.primary,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: ColorResources.heading,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '${product['thickness']} ${product['category']} plywood '
              'from ${product['brand']}. '
              'Contact the shop for available sheet sizes, '
              'stock and detailed specifications.',
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: ColorResources.text,
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: ColorResources.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ColorResources.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Technical Specifications',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ColorResources.heading,
                    ),
                  ),
                  Divider(color: ColorResources.border),
                  specification('Brand', '${product['brand']}'),
                  specification('Category', '${product['category']}'),
                  specification('Thickness', '${product['thickness']}'),
                  specification('Sheet size', '8 × 4 ft (32 sq.ft)'),
                  specification('Warranty', 'Confirm with shop'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      openPage(const SelectProductPage());
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ColorResources.primary,
                      side: const BorderSide(color: ColorResources.primary),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Compare'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      openPage(const ContactShopPage());
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ColorResources.primary,
                      side: const BorderSide(color: ColorResources.primary),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Contact'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  if (isLoggedIn) {
                    openPage(OrderSummaryPage(product: product));
                  } else {
                    openLogin();
                    showMessage('Please login to place an order.');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorResources.primary,
                  foregroundColor: ColorResources.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  isLoggedIn ? 'Place Order' : 'Login to Place Order',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),

            if (!isLoggedIn) ...[
              const SizedBox(height: 16),
              const Text(
                'Please login to place an order or save products.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: ColorResources.lightText),
              ),
            ],

            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        backgroundColor: ColorResources.background,
        selectedItemColor: ColorResources.primary,
        unselectedItemColor: ColorResources.text,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        onTap: (index) {
          if (index == 0) {
            openPage(const GuestHomePage());
          } else if (index == 1) {
            openPage(const BrowseProductsPage());
          } else if (!isLoggedIn) {
            openLogin();
            showMessage('Please login to access this section.');
          } else if (index == 2) {
            openPage(const WishlistPage());
          } else if (index == 3) {
            openPage(const MyOrdersPage());
          } else {
            openPage(const MyProfilePage());
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
