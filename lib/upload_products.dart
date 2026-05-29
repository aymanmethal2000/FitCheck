// lib/upload_products.dart
// ─────────────────────────────────────────────────────────────────────────────
// One-time data migration function to upload all products from DummyData.products
// to the Firestore 'products' collection.
// ─────────────────────────────────────────────────────────────────────────────

import 'package:cloud_firestore/cloud_firestore.dart';
import 'dummy_data.dart';

Future<void> uploadProducts() async {
  final firestore = FirebaseFirestore.instance;
  final collection = firestore.collection('products');

  for (final product in DummyData.products) {
    final docId = product['id'] as String;

    await collection.doc(docId).set({
      'id': product['id'],
      'name': product['name'],
      'price': product['price'],
      'priceValue': product['priceValue'],
      'image': product['image'],
      'tag': product['tag'],
      'rating': product['rating'],
      'brand': product['brand'],
      'category': product['category'],
    });
  }

  // ignore: avoid_print
  print('Upload complete');
}
