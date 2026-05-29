// lib/dummy_data.dart
// ─────────────────────────────────────────────────────────────────────────────
// Single source-of-truth for all seed products.
// uploadProducts() in upload_products.dart reads this list and pushes
// each entry to the Firestore 'products' collection.
// ─────────────────────────────────────────────────────────────────────────────

class DummyData {
  static const List<Map<String, dynamic>> products = [
    {
      'id': 'prod_001',
      'name': 'SLIM FIT T-SHIRT',
      'price': 'Rs2,499',
      'priceValue': 2499,
      'image':
          'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop',
      'tag': 'NEW',
      'rating': '4.5',
      'brand': 'NOIR SERIES',
      'category': 'T-SHIRTS',
    },
    {
      'id': 'prod_002',
      'name': 'FORMAL COMBO',
      'price': 'Rs8,299',
      'priceValue': 8299,
      'image':
          'https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?w=400&h=500&fit=crop',
      'tag': 'HOT',
      'rating': '4.8',
      'brand': 'LIMITED RELEASE',
      'category': 'COMBOS',
    },
    {
      'id': 'prod_003',
      'name': 'SLIM FIT SHIRT',
      'price': 'Rs3,999',
      'priceValue': 3999,
      'image':
          'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400&h=500&fit=crop',
      'tag': 'DROP',
      'rating': '4.2',
      'brand': 'TECHWEAR',
      'category': 'SHIRTS',
    },
    {
      'id': 'prod_004',
      'name': 'ELEGANT OFFICIAL COMBO',
      'price': 'Rs9,799',
      'priceValue': 9799,
      'image':
          'https://images.unsplash.com/photo-1593032465175-481ac7f401a0?w=400&h=500&fit=crop',
      'tag': '',
      'rating': '4.6',
      'brand': 'CLASSIC',
      'category': 'COMBOS',
    },
    {
      'id': 'prod_005',
      'name': 'LEATHER JACKET',
      'price': 'Rs6,199',
      'priceValue': 6199,
      'image':
          'https://images.unsplash.com/photo-1520975661595-6453be3f7070?w=400&h=500&fit=crop',
      'tag': 'SALE',
      'rating': '4.7',
      'brand': 'URBAN',
      'category': 'JACKETS',
    },
    {
      'id': 'prod_006',
      'name': 'OVERSIZED T-SHIRT',
      'price': 'Rs2,599',
      'priceValue': 2599,
      'image':
          'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=400&h=500&fit=crop',
      'tag': 'NEW',
      'rating': '4.3',
      'brand': 'LUXE',
      'category': 'T-SHIRTS',
    },
    {
      'id': 'prod_007',
      'name': 'STREET HOODIE',
      'price': 'Rs3,399',
      'priceValue': 3399,
      'image':
          'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400&h=500&fit=crop',
      'tag': '',
      'rating': '4.1',
      'brand': 'STREET',
      'category': 'HOODIES',
    },
    {
      'id': 'prod_008',
      'name': 'PREMIUM OFFICIAL COMBO',
      'price': 'Rs10,899',
      'priceValue': 10899,
      'image':
          'https://images.unsplash.com/photo-1617137968427-85924c800a22?w=400&h=500&fit=crop',
      'tag': 'HOT',
      'rating': '4.9',
      'brand': 'ESSENTIAL',
      'category': 'COMBOS',
    },
  ];
}
