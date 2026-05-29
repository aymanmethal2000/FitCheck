import 'package:flutter/material.dart';
import 'provider.dart';
import 'cart_provider.dart';

class FitCheckAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showCart;
  final bool showBack;
  final bool showMenu;
  final VoidCallback? onMenuTap;

  const FitCheckAppBar({
    super.key,
    this.title,
    this.showCart = true,
    this.showBack = false,
    this.showMenu = false,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF0A0A0A),
      elevation: 0,
      leading: showBack
          ? GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
            )
          : showMenu
              ? GestureDetector(
                  onTap: onMenuTap ?? () => Scaffold.of(context).openDrawer(),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Icon(Icons.menu, color: Color(0xFFD9FF00), size: 24),
                  ),
                )
              : null,
      title: title != null
          ? Text(
              title!,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 2,
              ),
            )
          : Text(
              'FITCHECK',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: const Color(0xFFD9FF00),
                letterSpacing: 2,
              ),
            ),
      centerTitle: true,
      actions: showCart
          ? [
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/cart'),
                child: Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(Icons.shopping_bag_outlined,
                          color: Color(0xFFD9FF00), size: 24),
                      Consumer<CartProvider>(
                        builder: (context, cart, child) {
                          if (cart.itemCount == 0) return const SizedBox();
                          return Positioned(
                            top: 10,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 12,
                                minHeight: 12,
                              ),
                              child: Text(
                                '${cart.itemCount}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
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
            ]
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
