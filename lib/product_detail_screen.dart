import 'package:flutter/material.dart';
import 'provider.dart';
import 'cart_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final dynamic product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String _selectedSize = 'M';
  String _selectedColor = 'black';
  bool _wishlist = false;
  final int _currentImage = 0;

  final List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL'];
  final List<Color> _colors = [
    Colors.black,
    const Color(0xFF1A1A2E),
    const Color(0xFF2D4A3E),
    const Color(0xFFCCFF00),
  ];

  @override
  Widget build(BuildContext context) {
    double currentPrice = 0.0;
    if (widget.product['priceValue'] != null) {
      currentPrice = (widget.product['priceValue'] as num).toDouble();
    } else {
      final priceStr = widget.product['price']?.toString().replaceAll(RegExp(r'[^0-9.]'), '') ?? '0';
      currentPrice = double.tryParse(priceStr) ?? 0.0;
    }
    String oldPriceStr = 'Rs${(currentPrice * 1.25).toStringAsFixed(2)}';

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Image hero
              SliverAppBar(
                expandedHeight: 380,
                pinned: true,
                backgroundColor: const Color(0xFF111111),
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A0A0A).withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back,
                        color: Colors.white, size: 18),
                  ),
                ),
                actions: [
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/cart'),
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A0A0A).withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            const Icon(Icons.shopping_bag_outlined,
                                color: Colors.white, size: 18),
                            Consumer<CartProvider>(
                              builder: (context, cart, child) {
                                if (cart.itemCount == 0) return const SizedBox();
                                return Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFCCFF00),
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 10,
                                      minHeight: 10,
                                    ),
                                    child: Text(
                                      '${cart.itemCount}',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 6,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    children: [
                      Container(
                        color: const Color(0xFF111111),
                        child: widget.product['image'] != null
                            ? Image.network(
                                widget.product['image'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              )
                            : const Center(
                                child: Icon(Icons.image_outlined,
                                    color: Color(0xFF2A2A2A), size: 60),
                              ),
                      ),
                      // Brand tag
                      Positioned(
                        top: 100,
                        left: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          color: const Color(0xFFCCFF00),
                          child: const Text(
                            'CYBER-TECH INDUSTRIES',
                            style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                                letterSpacing: 2),
                          ),
                        ),
                      ),
                      // Image dots
                      Positioned(
                        bottom: 16,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            3,
                            (i) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: _currentImage == i ? 20 : 6,
                              height: 3,
                              decoration: BoxDecoration(
                                color: _currentImage == i
                                    ? const Color(0xFFCCFF00)
                                    : const Color(0xFF444444),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product info
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'FITCHECK EXCLUSIVE',
                                  style: TextStyle(
                                      fontSize: 9,
                                      color: Color(0xFF777777),
                                      letterSpacing: 2,
                                      fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.product['name'] ?? 'PRODUCT NAME',
                                  style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                    height: 1.1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                widget.product['price'] ?? 'Rs0.00',
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFFCCFF00),
                                ),
                              ),
                              Text(
                                oldPriceStr,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.3),
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Size selector
                      const Text(
                        'SELECT SIZE',
                        style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF888888),
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: _sizes
                            .map((s) => GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedSize = s),
                                  child: Container(
                                    width: 42,
                                    height: 42,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: _selectedSize == s
                                          ? const Color(0xFFCCFF00)
                                          : const Color(0xFF1A1A1A),
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: _selectedSize == s
                                            ? const Color(0xFFCCFF00)
                                            : const Color(0xFF2A2A2A),
                                      ),
                                    ),
                                    child: Text(
                                      s,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: _selectedSize == s
                                            ? Colors.black
                                            : const Color(0xFF888888),
                                      ),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 20),
                      // Color selector
                      const Text(
                        'AVAILABLE COLORS',
                        style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF888888),
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: _colors
                            .map((c) => GestureDetector(
                                  onTap: () => setState(
                                      () => _selectedColor = c.toString()),
                                  child: Container(
                                    width: 28,
                                    height: 28,
                                    margin: const EdgeInsets.only(right: 10),
                                    decoration: BoxDecoration(
                                      color: c,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: _selectedColor == c.toString()
                                            ? const Color(0xFFCCFF00)
                                            : const Color(0xFF2A2A2A),
                                        width: _selectedColor == c.toString()
                                            ? 2
                                            : 1,
                                      ),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 24),
                      // Precision tag
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF111111),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: const Color(0xFF1E1E1E)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.verified,
                                    color: Color(0xFFCCFF00), size: 14),
                                SizedBox(width: 6),
                                Text(
                                  'Engineered Precision',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Constructed from a 3-layer bonded micro weave that provides exceptional durability, wrapped seams for maximum comfort, and fade-proof rigors.',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.5),
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Complete the fit
                      const Text(
                        'COMPLETE THE FIT',
                        style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF888888),
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 130,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF111111),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Center(
                            child: Icon(Icons.image_outlined,
                                color: Color(0xFF2A2A2A), size: 40),
                          ),
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // Bottom action bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF0A0A0A),
                border: Border(
                    top: BorderSide(color: Colors.white.withOpacity(0.1))),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _wishlist = !_wishlist),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFF2A2A2A)),
                      ),
                      child: Icon(
                        _wishlist ? Icons.favorite : Icons.favorite_border,
                        color: _wishlist
                            ? const Color(0xFFCCFF00)
                            : const Color(0xFF666666),
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          final cart =
                              Provider.of<CartProvider>(context, listen: false);
                          cart.addItem(CartItem(
                            id: widget.product['id']?.toString() ??
                                widget.product['name'],
                            name: widget.product['name'] ?? 'PRODUCT NAME',
                            sku: 'SIZE $_selectedSize',
                            price: double.tryParse(widget.product['price']
                                        ?.toString()
                                        .replaceAll('Rs', '')
                                        .replaceAll(',', '') ??
                                    '0') ??
                                0.0,
                            color: _colors.firstWhere(
                                (c) => c.toString() == _selectedColor,
                                orElse: () => Colors.black),
                            image: widget.product['image'],
                          ));

                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  '${widget.product['name']} added to cart'),
                              backgroundColor: const Color(0xFFCCFF00),
                              behavior: SnackBarBehavior.floating,
                              duration: const Duration(seconds: 3),
                              action: SnackBarAction(
                                label: 'VIEW CART',
                                textColor: Colors.black,
                                onPressed: () =>
                                    Navigator.pushNamed(context, '/cart'),
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.shopping_bag_outlined, size: 16),
                        label: const Text('ADD TO CART',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 2)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
