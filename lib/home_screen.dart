import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:math';
import 'fitcheck_appbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Map<String, dynamic>> fashionProducts;

  @override
  void initState() {
    super.initState();
    fashionProducts = _generateFashionProducts();
  }

  List<Map<String, dynamic>> _generateFashionProducts() {
    final List<String> fashionImages = [
      // SLIM FIT T-SHIRT
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',

      // FORMAL COMBO
      'https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?w=400&h=500&fit=crop',

      // SLIM FIT SHIRT
      'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400&h=500&fit=crop',

      // ELEGENT OFFICIAL COMBO
      'https://images.unsplash.com/photo-1593032465175-481ac7f401a0?w=400&h=500&fit=crop',

      // LEATHER JACKET
      'https://images.unsplash.com/photo-1520975661595-6453be3f7070?w=400&h=500&fit=crop',

      // OVERSIZED T-SHIRT
      'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=400&h=500&fit=crop',

      // STREET HOODIE
      'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400&h=500&fit=crop',

      // PREMIUM OFFICIAL COMBO
      'https://images.unsplash.com/photo-1617137968427-85924c800a22?w=400&h=500&fit=crop',
    ];

    final List<String> productNames = [
      'SLIM FIT T-SHIRT',
      'FORMAL COMBO',
      'SLIM FIT SHIRT',
      'ELEGENT OFFICIAL COMBO',
      'LEATHER JACKET',
      'OVERSIZED T-SHIRT',
      'STREET HOODIE',
      'PREMIUM OFFICIAL COMBO',
    ];

    final List<String> prices = [
      'Rs2,499',
      'Rs8,299',
      'Rs3,999',
      'Rs9,799',
      'Rs6,199',
      'Rs2,599',
      'Rs3,399',
      'Rs10,899',
    ];

    final List<String> tags = [
      'NEW',
      'HOT',
      'DROP',
      '',
      'SALE',
      'NEW',
      '',
      'HOT'
    ];

    final random = Random();
    List<Map<String, dynamic>> products = [];

    for (int i = 0; i < 8; i++) {
      products.add({
        'name': productNames[i],
        'price': prices[i],
        'image': fashionImages[i],
        'tag': tags[i],
        'rating': (random.nextDouble() * 2 + 3).toStringAsFixed(1),
      });
    }

    return products;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            /// APP BAR
            SliverToBoxAdapter(
              child: FitCheckAppBar(
                showMenu: true,
                onMenuTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Menu coming soon'),
                      backgroundColor: Color(0xFFCCFF00),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),

            /// GREETING
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hey, ${FirebaseAuth.instance.currentUser?.displayName?.isNotEmpty == true ? FirebaseAuth.instance.currentUser!.displayName!.split(' ').first : 'User'} 🔥',
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'CURATED FOR YOUR AESTHETIC',
                      style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF777777),
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),

            /// SEARCH BAR
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFF151515),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextField(
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'FIND YOUR FIT...',
                      hintStyle:
                          const TextStyle(color: Color(0xFF555555), fontSize: 12),
                      prefixIcon:
                          const Icon(Icons.search, color: Color(0xFF555555), size: 20),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ),
            ),

            /// PROMO BANNER
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    image: const DecorationImage(
                      image: NetworkImage(
                          'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=800'),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                          Colors.black26, BlendMode.darken),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD9FF00),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'LIMITED EDITION',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900),
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'NEW DROPS',
                              style: TextStyle(
                                  color: Color(0xFFD9FF00),
                                  fontSize: 32,
                                  fontWeight: FontWeight.w900,
                                  height: 1),
                            ),
                            const SizedBox(height: 10),
                            const SizedBox(
                              width: 200,
                              child: Text(
                                'The Underground Season Vol. 4 is now live.',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// CATEGORIES
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'CATEGORIES',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1),
                        ),
                        Text(
                          'VIEW ALL',
                          style: TextStyle(
                              color: Color(0xFFD9FF00),
                              fontSize: 10,
                              fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        _buildCategoryChip('MEN', true),
                        _buildCategoryChip('WOMEN', false),
                        _buildCategoryChip('SNEAKERS', false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),

            /// TRENDING HEADER
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: const Text(
                  'TRENDING NOW',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1),
                ),
              ),
            ),

            /// PRODUCT GRID
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.62,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildProductCard(context, index),
                  childCount: fashionProducts.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFD9FF00) : const Color(0xFF151515),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
            color: isSelected ? Colors.black : Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5),
      ),
    );
  }

  final Set<int> _favorites = {1}; // Default favorite for demo like image

  Widget _buildProductCard(BuildContext context, int index) {
    final p = fashionProducts[index];
    final isFavorite = _favorites.contains(index);

    // Some mock brand names for better UI matching
    final List<String> brands = [
      'NOIR SERIES',
      'LIMITED RELEASE',
      'TECHWEAR',
      'CLASSIC',
      'URBAN',
      'LUXE',
      'STREET',
      'ESSENTIAL'
    ];

    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        '/product',
        arguments: {'product': p},
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// IMAGE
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
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(Icons.broken_image, color: Colors.grey),
                        );
                      },
                    ),
                  ),

                  /// FAVORITE
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isFavorite) {
                            _favorites.remove(index);
                          } else {
                            _favorites.add(index);
                          }
                        });
                      },
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          size: 16,
                          color: isFavorite ? const Color(0xFFD9FF00) : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// DETAILS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  brands[index % brands.length],
                  style: const TextStyle(
                      fontSize: 9,
                      color: Color(0xFF777777),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5),
                ),
                const SizedBox(height: 4),
                Text(
                  p['name'],
                  style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  p['price'],
                  style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFFD9FF00),
                      fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
