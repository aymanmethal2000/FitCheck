import 'package:flutter/material.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';
import 'shipping_addresses_screen.dart';
import 'settings_screen.dart';
import 'help_center_screen.dart';
import 'auth_service.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool _darkMode = true;

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.person_outline, 'label': 'MY ORDERS', 'route': null},
    {'icon': Icons.favorite_border, 'label': 'WISHLIST', 'route': null},
    {
      'icon': Icons.local_shipping_outlined,
      'label': 'SHIPPING ADDRESSES',
      'route': null
    },
    {'icon': Icons.settings_outlined, 'label': 'SETTINGS', 'route': null},
    {'icon': Icons.help_outline, 'label': 'HELP CENTER', 'route': null},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          'FITCHECK',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: const Color(0xFFCCFF00),
            letterSpacing: 3,
            shadows: [
              Shadow(
                color: const Color(0xFFCCFF00).withOpacity(0.4),
                blurRadius: 10,
              )
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('No new notifications'),
                    backgroundColor: Color(0xFFCCFF00),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Icon(Icons.notifications_outlined,
                  color: Color(0xFF666666), size: 22),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Color(0xFF111111),
                border: Border(bottom: BorderSide(color: Color(0xFF1E1E1E))),
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: const Color(0xFFCCFF00), width: 2),
                          color: const Color(0xFF2A2A2A),
                        ),
                        child: const Icon(Icons.person,
                            color: Color(0xFF666666), size: 36),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onTap: _showEditProfileDialog,
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              color: Color(0xFFCCFF00),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.edit,
                                color: Colors.black, size: 11),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    AuthService().currentUser?.displayName ?? 'USER',
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 2),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'CUSTOMER | VIP •',
                    style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF777777),
                        letterSpacing: 2),
                  ),
                  const SizedBox(height: 16),
                  // Stats row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                          onTap: () => _handleMenuItemTap('MY ORDERS'),
                          child: _buildStat('28', 'ORDERS')),
                      Container(
                          width: 1,
                          height: 30,
                          color: const Color(0xFF2A2A2A),
                          margin: const EdgeInsets.symmetric(horizontal: 24)),
                      GestureDetector(
                          onTap: () => _handleMenuItemTap('WISHLIST'),
                          child: _buildStat('142', 'WISHLIST')),
                      Container(
                          width: 1,
                          height: 30,
                          color: const Color(0xFF2A2A2A),
                          margin: const EdgeInsets.symmetric(horizontal: 24)),
                      _buildStat('5.2K', 'POINTS'),
                    ],
                  ),
                ],
              ),
            ),
            // Menu Items
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ..._menuItems.map((item) => _buildMenuItem(
                        item['icon'] as IconData,
                        item['label'] as String,
                      )),
                  // Dark Mode Toggle
                  Container(
                    margin: const EdgeInsets.only(bottom: 2),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xFF1E1E1E)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Icon(Icons.dark_mode_outlined,
                              color: Color(0xFF888888), size: 16),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Text(
                            'DARK MODE',
                            style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5),
                          ),
                        ),
                        Switch(
                          value: _darkMode,
                          onChanged: (v) {
                            setState(() => _darkMode = v);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(v
                                    ? 'Dark Mode Enabled'
                                    : 'Light Mode placeholder - App remains dark themed'),
                                backgroundColor: const Color(0xFFCCFF00),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          activeThumbColor: const Color(0xFFCCFF00),
                          activeTrackColor: const Color(0xFF1A2A0A),
                          inactiveThumbColor: const Color(0xFF444444),
                          inactiveTrackColor: const Color(0xFF1A1A1A),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Logout
                  GestureDetector(
                    onTap: _showLogoutDialog,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A0A0A),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFF3A1A1A)),
                      ),
                      child: const Text(
                        'LOGOUT',
                        style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFFFF4444),
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xFFCCFF00)),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
              fontSize: 9, color: Color(0xFF777777), letterSpacing: 1.5),
        ),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        tileColor: const Color(0xFF111111),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(color: Color(0xFF1E1E1E)),
        ),
        leading: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(icon, color: const Color(0xFF888888), size: 16),
        ),
        title: Text(
          label,
          style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5),
        ),
        trailing:
            const Icon(Icons.chevron_right, color: Color(0xFF444444), size: 18),
        onTap: () => _handleMenuItemTap(label),
      ),
    );
  }

  void _handleMenuItemTap(String label) {
    switch (label) {
      case 'MY ORDERS':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const OrdersScreen()),
        );
        break;
      case 'WISHLIST':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WishlistScreen()),
        );
        break;
      case 'SHIPPING ADDRESSES':
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const ShippingAddressesScreen()),
        );
        break;
      case 'SETTINGS':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SettingsScreen()),
        );
        break;
      case 'HELP CENTER':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HelpCenterScreen()),
        );
        break;
    }
  }

  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF111111),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Color(0xFF1E1E1E)),
        ),
        title: const Text(
          'EDIT PROFILE',
          style: TextStyle(
              color: Color(0xFFCCFF00),
              fontSize: 16,
              fontWeight: FontWeight.w900,
              letterSpacing: 2),
        ),
        content: const Text(
          'Profile editing functionality will be available in the next update.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFFCCFF00), fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF111111),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Color(0xFF1E1E1E)),
        ),
        title: const Text(
          'LOGOUT',
          style: TextStyle(
              color: Color(0xFFFF4444),
              fontSize: 16,
              fontWeight: FontWeight.w900,
              letterSpacing: 2),
        ),
        content: const Text(
          'Are you sure you want to logout from your account?',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'CANCEL',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text(
              'LOGOUT',
              style: TextStyle(color: Color(0xFFFF4444), fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }
}
