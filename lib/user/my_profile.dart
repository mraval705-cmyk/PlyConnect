import 'package:flutter/material.dart';
import '../components/guest_page.dart';
import '../resources/color_resources.dart';
import '../guest/welcome.dart';
import '../login.dart';
import '../resources/sample_data.dart';
import '../services/auth_service.dart';
import 'change_password.dart';
import 'edit_address.dart';
import 'edit_profile.dart';
import 'my_orders.dart';
import 'wishlist.dart';

class MyProfilePage extends StatefulWidget {
  const MyProfilePage({super.key});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> openPage(Widget page) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );

    if (mounted) {
      setState(() {});
    }
  }

  String get firstLetter {
    final name = SampleData.nameText;
    if (name.isEmpty) return 'G';
    return name[0].toUpperCase();
  }

  Widget information(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: ColorResources.lightText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: ColorResources.heading,
            ),
          ),
        ],
      ),
    );
  }

  Widget card(Widget child) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorResources.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorResources.border),
      ),
      child: child,
    );
  }

  Future<void> logout() async {
    await AuthService.logout();
    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const WelcomePage(),
      ),
      (route) => false,
    );
  }

  Widget menuItem(IconData icon, String title, Widget? page) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: ColorResources.primary),
      title: Text(
        title,
        style: const TextStyle(color: ColorResources.heading),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: ColorResources.lightText,
      ),
      onTap: () {
        if (title == 'Logout') {
          logout();
        } else if (page == null) {
          showMessage('$title will be connected later.');
        } else {
          openPage(page);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = SampleData.isLoggedIn;
    final userName = SampleData.nameText.isNotEmpty
        ? SampleData.nameText
        : (isLoggedIn ? 'Customer' : 'Guest User');
    final userEmail = SampleData.emailText.isNotEmpty
        ? SampleData.emailText
        : (isLoggedIn ? '' : 'guest@plyconnect.com');
    final userMobile = SampleData.mobileText.isNotEmpty
        ? '+91 ${SampleData.mobileText}'
        : (isLoggedIn ? 'Not added' : 'Please log in');

    return GuestPage(
      title: 'My Profile',
      selectedIndex: 4,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),

            Center(
              child: Container(
                width: 96,
                height: 96,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ColorResources.background,
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorResources.border, width: 2),
                ),
                child: Text(
                  firstLetter,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: ColorResources.primary,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              userName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ColorResources.primary,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              userEmail,
              textAlign: TextAlign.center,
              style: const TextStyle(color: ColorResources.text),
            ),

            const SizedBox(height: 6),

            Text(
              userMobile,
              textAlign: TextAlign.center,
              style: const TextStyle(color: ColorResources.text),
            ),

            if (!isLoggedIn) ...[
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginPage(),
                    ),
                  ).then((_) {
                    if (mounted) setState(() {});
                  });
                },
                icon: const Icon(Icons.login),
                label: const Text('Login / Sign Up Now'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorResources.primary,
                  foregroundColor: ColorResources.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 24),

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Personal Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: ColorResources.primary,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => openPage(const EditProfilePage()),
                        child: const Text(
                          'Edit Profile',
                          style: TextStyle(color: ColorResources.primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  information('FULL NAME', userName),
                  information('MOBILE NUMBER', userMobile),
                  information('EMAIL ADDRESS', userEmail),
                ],
              ),
            ),

            const SizedBox(height: 20),

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Delivery Address',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: ColorResources.primary,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => openPage(const EditAddressPage()),
                        child: const Text(
                          'Edit Address',
                          style: TextStyle(color: ColorResources.primary),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: ColorResources.background,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      SampleData.addressText.isNotEmpty
                          ? SampleData.addressText
                          : '123, 4th Floor, Hemkunt Tower, Nehru Place, New Delhi',
                      style: const TextStyle(
                        height: 1.6,
                        color: ColorResources.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            card(
              Column(
                children: [
                  menuItem(
                    Icons.favorite_border,
                    'My Wishlist',
                    const WishlistPage(),
                  ),
                  const Divider(height: 1, color: ColorResources.border),
                  menuItem(
                    Icons.receipt_long_outlined,
                    'My Orders',
                    const MyOrdersPage(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            card(
              Column(
                children: [
                  menuItem(
                    Icons.lock_outline,
                    'Change Password',
                    const ChangePasswordPage(),
                  ),
                  const Divider(height: 1, color: ColorResources.border),
                  menuItem(Icons.logout, 'Logout', null),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
