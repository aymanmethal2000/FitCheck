import 'package:flutter/material.dart';

class Order {
  final String id;
  final DateTime date;
  final List<CartItem> items;
  final double total;
  final String status;
  final String shippingName;
  final String shippingAddress;
  final String paymentMethod;

  Order({
    required this.id,
    required this.date,
    required this.items,
    required this.total,
    this.status = 'Processing',
    required this.shippingName,
    required this.shippingAddress,
    required this.paymentMethod,
  });
}

class CartItem {
  final String id;
  final String name;
  final String sku;
  final double price;
  int qty;
  final Color color;
  final String? image;

  CartItem({
    required this.id,
    required this.name,
    required this.sku,
    required this.price,
    this.qty = 1,
    required this.color,
    this.image,
  });
}

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => [..._items];

  int get itemCount => _items.length;

  double get subtotal => _items.fold(0, (sum, item) => sum + item.price * item.qty);
  double get shipping => 190.50;
  double get taxes => 90.80;
  double get total => subtotal + shipping + taxes;

  void addItem(CartItem item) {
    // Check if item already exists in cart (same ID and color and SKU/Size)
    final existingIndex = _items.indexWhere((i) => i.id == item.id && i.sku == item.sku && i.color == item.color);
    
    if (existingIndex >= 0) {
      _items[existingIndex].qty += item.qty;
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void updateQuantity(int index, int delta) {
    _items[index].qty += delta;
    if (_items[index].qty <= 0) {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => [..._orders];

  int get orderCount => _orders.length;

  void addOrder(Order order) {
    _orders.insert(0, order);
    notifyListeners();
  }
}
