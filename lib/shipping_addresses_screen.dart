import 'package:flutter/material.dart';

class ShippingAddressesScreen extends StatefulWidget {
  const ShippingAddressesScreen({super.key});

  @override
  State<ShippingAddressesScreen> createState() =>
      _ShippingAddressesScreenState();
}

class _ShippingAddressesScreenState extends State<ShippingAddressesScreen> {
  // Sample addresses
  List<Map<String, dynamic>> addresses = [
    {
      'title': 'Home',
      'address': '123 Main Street, Apt 4B',
      'city': 'Colombo 12, Sri Lanka',
      'phone': '+94 (77) 123-4567',
      'isDefault': true,
    },
    {
      'title': 'Office',
      'address': '456 Business Ave, Dehiwala',
      'city': 'Colombo, Sri Lanka',
      'phone': '+94 (11) 987-6543',
      'isDefault': false,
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
          'SHIPPING ADDRESSES',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Color(0xFFCCFF00),
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () => _showAddAddressDialog(),
            child: const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.add, color: Color(0xFFCCFF00), size: 24),
            ),
          ),
        ],
      ),
      body: addresses.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on_outlined,
                      color: Color(0xFF444444), size: 48),
                  const SizedBox(height: 16),
                  const Text(
                    'No Addresses Added',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => _showAddAddressDialog(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFCCFF00),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 12),
                    ),
                    child: const Text(
                      'ADD ADDRESS',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                final address = addresses[index];
                return _buildAddressCard(address, index);
              },
            ),
    );
  }

  Widget _buildAddressCard(Map<String, dynamic> address, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: address['isDefault']
              ? const Color(0xFFCCFF00)
              : const Color(0xFF1E1E1E),
          width: address['isDefault'] ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    address['title'] == 'Home'
                        ? Icons.home_outlined
                        : Icons.business_outlined,
                    color: const Color(0xFFCCFF00),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    address['title'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  if (address['isDefault'])
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFCCFF00),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'DEFAULT',
                        style: TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        ),
                      ),
                    ),
                ],
              ),
              GestureDetector(
                onTap: () => _showAddressOptionsMenu(index),
                child: const Icon(Icons.more_vert,
                    color: Color(0xFF888888), size: 18),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            address['address'],
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF888888),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            address['city'],
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF888888),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            address['phone'],
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF888888),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (!address['isDefault'])
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        for (var addr in addresses) {
                          addr['isDefault'] = false;
                        }
                        addresses[index]['isDefault'] = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFF1E1E1E)),
                      ),
                      child: const Text(
                        'SET AS DEFAULT',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFCCFF00),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddressOptionsMenu(int index) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111111),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit, color: Color(0xFFCCFF00)),
              title: const Text(
                'Edit Address',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                _showAddAddressDialog(isEdit: true, index: index);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text(
                'Delete Address',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                setState(() => addresses.removeAt(index));
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAddressDialog({bool isEdit = false, int? index}) {
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final cityController = TextEditingController();
    final phoneController = TextEditingController();

    if (isEdit && index != null) {
      nameController.text = addresses[index]['title'];
      addressController.text = addresses[index]['address'];
      cityController.text = addresses[index]['city'];
      phoneController.text = addresses[index]['phone'];
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFF111111),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isEdit ? 'EDIT ADDRESS' : 'ADD ADDRESS',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFCCFF00),
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 20),
                _buildTextField(nameController, 'Address Name (Home, Office)'),
                const SizedBox(height: 12),
                _buildTextField(addressController, 'Street Address'),
                const SizedBox(height: 12),
                _buildTextField(cityController, 'City, State ZIP'),
                const SizedBox(height: 12),
                _buildTextField(phoneController, 'Phone Number'),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: const Color(0xFF1E1E1E)),
                          ),
                          child: const Text(
                            'CANCEL',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          if (isEdit && index != null) {
                            setState(() {
                              addresses[index] = {
                                'title': nameController.text,
                                'address': addressController.text,
                                'city': cityController.text,
                                'phone': phoneController.text,
                                'isDefault': addresses[index]['isDefault'],
                              };
                            });
                          } else {
                            setState(() {
                              addresses.add({
                                'title': nameController.text,
                                'address': addressController.text,
                                'city': cityController.text,
                                'phone': phoneController.text,
                                'isDefault': false,
                              });
                            });
                          }
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFFCCFF00),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            isEdit ? 'UPDATE' : 'ADD',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF666666)),
        filled: true,
        fillColor: const Color(0xFF1A1A1A),
        contentPadding: const EdgeInsets.all(12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFF1E1E1E)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFF1E1E1E)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFCCFF00)),
        ),
      ),
    );
  }
}
