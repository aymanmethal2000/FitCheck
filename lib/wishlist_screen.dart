import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  // Sample wishlist items
  List<Map<String, dynamic>> wishlistItems = [
    {
      'name': 'Premium Hoodie',
      'price': 'Rs89.99',
      'rating': 4.8,
      'icon': Icons.shopping_bag,
    },
    {
      'name': 'Vintage Tee',
      'price': 'Rs34.99',
      'rating': 4.6,
      'icon': Icons.checkroom,
    },
    {
      'name': 'Cargo Pants',
      'price': 'Rs79.99',
      'rating': 4.7,
      'icon': Icons.shopping_bag,
    },
    {
      'name': 'Leather Jacket',
      'price': 'Rs199.99',
      'rating': 4.9,
      'icon': Icons.checkroom,
    },
    {
      'name': 'Canvas Sneakers',
      'price': 'Rs99.99',
      'rating': 4.5,
      'icon': Icons.shopping_bag,
    },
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
        title: const Text(
          'WISHLIST',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: Color(0xFFCCFF00),
            letterSpacing: 2,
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
                    content: Text('Wishlist cleared'),
                    backgroundColor: Color(0xFFCCFF00),
                    duration: Duration(seconds: 1),
                  ),
                );
                setState(() => wishlistItems.clear());
              },
              child: const Icon(Icons.delete_outline,
                  color: Color(0xFF888888), size: 22),
            ),
          ),
        ],
      ),
      body: wishlistItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_border,
                      color: Color(0xFF444444), size: 48),
                  const SizedBox(height: 16),
                  const Text(
                    'No Wishlist Items',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: wishlistItems.length,
              itemBuilder: (context, index) {
                final item = wishlistItems[index];
                return _buildWishlistItem(item, index);
              },
            ),
    );
  }

  Widget _buildWishlistItem(Map<String, dynamic> item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1E1E1E)),
      ),
      child: Row(
        children: [
          // Item Icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(item['icon'] as IconData,
                color: const Color(0xFFCCFF00), size: 28),
          ),
          const SizedBox(width: 16),
          // Item Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFCCFF00), size: 12),
                    const SizedBox(width: 4),
                    Text(
                      '${item['rating']}',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item['price'],
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFCCFF00),
                  ),
                ),
              ],
            ),
          ),
          // Action Buttons
          Column(
            children: [
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${item['name']} added to cart'),
                      backgroundColor: Color(0xFFCCFF00),
                      duration: const Duration(seconds: 3),
                    ),
                  );
                },
                child: const Icon(Icons.shopping_bag_outlined,
                    color: Color(0xFFCCFF00), size: 18),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  setState(() => wishlistItems.removeAt(index));
                },
                child: const Icon(Icons.favorite, color: Colors.red, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
