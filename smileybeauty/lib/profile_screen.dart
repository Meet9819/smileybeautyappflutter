import 'package:flutter/material.dart';
import '../models/cart.dart';
import 'cart_screen.dart';

class ProfileScreen extends StatelessWidget {
  final Cart cart;

  const ProfileScreen({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5A2D3A),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFCEEF3), Color(0xFFFFF8FA)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                children: [
                  // Avatar
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEC4884), Color(0xFFEC4884)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFEC4884).withOpacity(0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Priya Sharma',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5A2D3A),
                      fontFamily: 'Georgia',
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'priya.sharma@gmail.com',
                    style: TextStyle(color: Color(0xFF8C6570), fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEC4884).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '⭐ Premium Member',
                      style: TextStyle(
                        color: Color(0xFFEC4884),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Stats row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _statCard('12', 'Orders'),
                  const SizedBox(width: 12),
                  _statCard('4', 'Wishlist'),
                  const SizedBox(width: 12),
                  _statCard('${cart.itemCount}', 'In Cart'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'My Account',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5A2D3A),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _menuItem(Icons.shopping_bag_outlined, 'My Orders',
                      'View all past orders', () {}),
                  _menuItem(Icons.location_on_outlined, 'Delivery Address',
                      'Manage delivery addresses', () {}),
                  _menuItem(Icons.credit_card_outlined, 'Payment Methods',
                      'Cards and wallets', () {}),
                  _menuItem(
                    Icons.shopping_cart_outlined,
                    'My Cart',
                    '${cart.itemCount} item${cart.itemCount == 1 ? '' : 's'} in cart',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CartScreen(
                            cart: cart,
                            onCartUpdated: () {},
                          ),
                        ),
                      );
                    },
                    trailing: cart.itemCount > 0
                        ? Container(
                            width: 22,
                            height: 22,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEC4884),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${cart.itemCount}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                        : null,
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'Preferences',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5A2D3A),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _menuItem(Icons.notifications_outlined, 'Notifications',
                      'Manage your alerts', () {}),
                  _menuItem(Icons.favorite_outline, 'Wishlist',
                      'Saved products', () {}),
                  _menuItem(Icons.star_outline, 'Reviews',
                      'Your product ratings', () {}),

                  const SizedBox(height: 16),
                  const Text(
                    'Support',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5A2D3A),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _menuItem(Icons.help_outline, 'Help Center',
                      'FAQ and support', () {}),
                  _menuItem(Icons.privacy_tip_outlined, 'Privacy Policy',
                      'How we use your data', () {}),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Logout button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.logout, color: Color(0xFFEC4884)),
                  label: const Text(
                    'Logout',
                    style: TextStyle(
                      color: Color(0xFFEC4884),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: Color(0xFFEC4884)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.07),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFFEC4884),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF8C6570),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    Widget? trailing,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFCEEF3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: const Color(0xFFEC4884), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5A2D3A),
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF8C6570),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            trailing ??
                const Icon(Icons.chevron_right, color: Color(0xFFCCA0B0)),
          ],
        ),
      ),
    );
  }
}
