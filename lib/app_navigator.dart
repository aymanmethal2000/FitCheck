import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const SearchScreen(),
    const CartScreen(),
    const UserProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 80,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F0F),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.grid_view_rounded, 0),
          _buildNavItem(Icons.search, 1),
          _buildNavItem(Icons.add_box_outlined, 2),
          _buildNavItem(Icons.person_outline_rounded, 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFD9FF00) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.black : const Color(0xFF444444),
          size: 24,
        ),
      ),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<Map<String, dynamic>> _allProducts = [
    {
      'name': 'SLIM FIT T-SHIRT',
      'price': 'Rs2,499',
      'image': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
      'tag': 'NEW',
      'rating': '4.5',
      'brand': 'NOIR SERIES',
    },
    {
      'name': 'FORMAL COMBO',
      'price': 'Rs8,299',
      'image': 'https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?w=400&h=500&fit=crop',
      'tag': 'HOT',
      'rating': '4.8',
      'brand': 'LIMITED RELEASE',
    },
    {
      'name': 'SLIM FIT SHIRT',
      'price': 'Rs3,999',
      'image': 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400&h=500&fit=crop',
      'tag': 'DROP',
      'rating': '4.2',
      'brand': 'TECHWEAR',
    },
    {
      'name': 'ELEGANT OFFICIAL COMBO',
      'price': 'Rs9,799',
      'image': 'https://images.unsplash.com/photo-1593032465175-481ac7f401a0?w=400&h=500&fit=crop',
      'tag': '',
      'rating': '4.6',
      'brand': 'CLASSIC',
    },
    {
      'name': 'LEATHER JACKET',
      'price': 'Rs6,199',
      'image': 'https://images.unsplash.com/photo-1520975661595-6453be3f7070?w=400&h=500&fit=crop',
      'tag': 'SALE',
      'rating': '4.7',
      'brand': 'URBAN',
    },
    {
      'name': 'OVERSIZED T-SHIRT',
      'price': 'Rs2,599',
      'image': 'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=400&h=500&fit=crop',
      'tag': 'NEW',
      'rating': '4.3',
      'brand': 'LUXE',
    },
    {
      'name': 'STREET HOODIE',
      'price': 'Rs3,399',
      'image': 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400&h=500&fit=crop',
      'tag': '',
      'rating': '4.1',
      'brand': 'STREET',
    },
    {
      'name': 'PREMIUM OFFICIAL COMBO',
      'price': 'Rs10,899',
      'image': 'https://images.unsplash.com/photo-1617137968427-85924c800a22?w=400&h=500&fit=crop',
      'tag': 'HOT',
      'rating': '4.9',
      'brand': 'ESSENTIAL',
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    if (_query.isEmpty) return _allProducts;
    return _allProducts
        .where((p) =>
            p['name'].toString().toLowerCase().contains(_query.toLowerCase()) ||
            p['brand'].toString().toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredProducts;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF151515),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF2A2A2A)),
                ),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Search drops...',
                    hintStyle: TextStyle(color: Color(0xFF444444), fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF555555), size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
            ),

            // Result count label
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Text(
                _query.isEmpty
                    ? 'ALL DROPS — ${results.length} ITEMS'
                    : '${results.length} RESULT${results.length == 1 ? '' : 'S'} FOR "${ _query.toUpperCase()}"',
                style: const TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Product grid or empty state
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off_rounded,
                              color: Color(0xFF333333), size: 64),
                          const SizedBox(height: 16),
                          Text(
                            'No results for "$_query"',
                            style: const TextStyle(
                              color: Color(0xFF555555),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Try a different keyword',
                            style: TextStyle(
                              color: Color(0xFF333333),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 20,
                        childAspectRatio: 0.62,
                      ),
                      itemCount: results.length,
                      itemBuilder: (context, index) =>
                          _buildProductCard(context, results[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Map<String, dynamic> p) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        '/product',
        arguments: {'product': p},
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: const Color(0xFF111111),
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      p['image'],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFFD9FF00),
                            strokeWidth: 2,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => const Center(
                        child: Icon(Icons.broken_image, color: Colors.grey),
                      ),
                    ),
                  ),
                  // Tag badge
                  if ((p['tag'] as String).isNotEmpty)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD9FF00),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          p['tag'],
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Details
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p['brand'],
                  style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFF777777),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  p['name'],
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  p['price'],
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFFD9FF00),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
