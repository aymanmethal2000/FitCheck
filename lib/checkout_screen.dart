import 'package:flutter/material.dart';
import 'provider.dart';
import 'cart_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _step = 0; // 0=shipping, 1=payment
  String _paymentMethod = 'card';

  final _steps = ['SHIPPING', 'PAYMENT', 'REVIEW'];

  // Shipping form controllers
  final _nameCtrl = TextEditingController();
  final _address1Ctrl = TextEditingController();
  final _address2Ctrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _zipCtrl = TextEditingController();
  final _countryCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  // Payment form controllers
  final _cardNumberCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();
  final _cardholderNameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _address1Ctrl.dispose();
    _address2Ctrl.dispose();
    _cityCtrl.dispose();
    _zipCtrl.dispose();
    _countryCtrl.dispose();
    _phoneCtrl.dispose();
    _cardNumberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    _cardholderNameCtrl.dispose();
    super.dispose();
  }

  bool _validateStep() {
    if (_step == 0) {
      // Shipping: all except address2 are required
      if (_nameCtrl.text.trim().isEmpty ||
          _address1Ctrl.text.trim().isEmpty ||
          _cityCtrl.text.trim().isEmpty ||
          _zipCtrl.text.trim().isEmpty ||
          _countryCtrl.text.trim().isEmpty ||
          _phoneCtrl.text.trim().isEmpty) {
        return false;
      }
    } else if (_step == 1 && _paymentMethod == 'card') {
      if (_cardNumberCtrl.text.trim().isEmpty ||
          _expiryCtrl.text.trim().isEmpty ||
          _cvvCtrl.text.trim().isEmpty ||
          _cardholderNameCtrl.text.trim().isEmpty) {
        return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text('CHECKOUT',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 2)),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                'STEP ${_step + 1} OF 3',
                style: const TextStyle(
                    fontSize: 10, color: Color(0xFF777777), letterSpacing: 1.5),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress stepper
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: const Color(0xFF111111),
            child: Row(
              children: List.generate(_steps.length * 2 - 1, (i) {
                if (i.isOdd) {
                  return Expanded(
                    child: Container(
                      height: 1,
                      color: i ~/ 2 < _step
                          ? const Color(0xFFCCFF00)
                          : const Color(0xFF2A2A2A),
                    ),
                  );
                }
                final stepIndex = i ~/ 2;
                final isActive = stepIndex == _step;
                final isDone = stepIndex < _step;
                return Column(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isDone
                            ? const Color(0xFFCCFF00)
                            : isActive
                                ? Colors.transparent
                                : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isActive || isDone
                              ? const Color(0xFFCCFF00)
                              : const Color(0xFF333333),
                          width: 1.5,
                        ),
                      ),
                      child: isDone
                          ? const Icon(Icons.check,
                              color: Colors.black, size: 14)
                          : Text(
                              '${stepIndex + 1}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: isActive
                                    ? const Color(0xFFCCFF00)
                                    : const Color(0xFF444444),
                              ),
                            ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _steps[stepIndex],
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: isActive
                            ? const Color(0xFFCCFF00)
                            : const Color(0xFF555555),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
          const Divider(color: Color(0xFF1E1E1E), height: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _step == 0
                  ? _buildShippingForm()
                  : _step == 1
                      ? _buildPaymentForm()
                      : _buildOrderReview(cart),
            ),
          ),
          // Bottom action
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF111111),
              border: Border(top: BorderSide(color: Color(0xFF1E1E1E))),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  if (_step < 2) {
                    if (_validateStep()) {
                      setState(() => _step++);
                    } else {
                      _showFillFirstSnackbar();
                    }
                  } else {
                    if (_validateStep()) {
                      _showOrderConfirmation(cart);
                    } else {
                      _showFillFirstSnackbar();
                    }
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _step < 2 ? 'CONTINUE' : 'PLACE ORDER',
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 3),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShippingForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('SHIPPING ADDRESS'),
        const SizedBox(height: 16),
        _buildField('FULL NAME', 'Enter your name', _nameCtrl),
        _buildField('ADDRESS LINE 1', 'Street address', _address1Ctrl),
        _buildField('ADDRESS LINE 2', 'Apt, suite, etc. (optional)', _address2Ctrl),
        Row(
          children: [
            Expanded(child: _buildField('CITY', 'City', _cityCtrl)),
            const SizedBox(width: 12),
            Expanded(child: _buildField('ZIP CODE', '00000', _zipCtrl)),
          ],
        ),
        _buildField('COUNTRY', 'Select country', _countryCtrl),
        _buildField('PHONE', '+1 000 000 0000', _phoneCtrl),
      ],
    );
  }

  Widget _buildPaymentForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('PAYMENT METHOD'),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildPaymentOption('card', Icons.credit_card, 'CARD'),
            const SizedBox(width: 10),
            _buildPaymentOption(
                'Cash On Delivery', Icons.money, 'Cash On Delivery'),
          ],
        ),
        const SizedBox(height: 20),
        if (_paymentMethod == 'card') ...[
          _buildField('CARD NUMBER', '0000 0000 0000 0000', _cardNumberCtrl),
          Row(
            children: [
              Expanded(child: _buildField('EXPIRY', 'MM / YY', _expiryCtrl)),
              const SizedBox(width: 12),
              Expanded(child: _buildField('CVV', '•••', _cvvCtrl)),
            ],
          ),
          _buildField('CARDHOLDER NAME', 'Name on card', _cardholderNameCtrl),
        ],
      ],
    );
  }

  Widget _buildOrderReview(CartProvider cart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('ORDER REVIEW'),
        const SizedBox(height: 16),
        ...cart.items.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF111111),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: const Color(0xFF1E1E1E)),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: item.image != null
                      ? Image.network(item.image!, fit: BoxFit.cover)
                      : const Icon(Icons.image_outlined,
                          color: Color(0xFF333333), size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name,
                          style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text('${item.sku} • Qty ${item.qty}',
                          style: const TextStyle(
                              fontSize: 10, color: Color(0xFF666666))),
                    ],
                  ),
                ),
                Text('Rs${(item.price * item.qty).toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFFCCFF00),
                        fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildSectionTitle('ORDER SUMMARY'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF111111),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: const Color(0xFF1E1E1E)),
          ),
          child: Column(
            children: [
              _buildReviewRow('SUBTOTAL', 'Rs${cart.subtotal.toStringAsFixed(2)}'),
              const SizedBox(height: 8),
              _buildReviewRow('SHIPPING', 'Rs${cart.shipping.toStringAsFixed(2)}'),
              _buildReviewRow('TAXES', 'Rs${cart.taxes.toStringAsFixed(2)}'),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(color: Color(0xFF2A2A2A)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('TOTAL',
                      style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5)),
                  Text('Rs${cart.total.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontSize: 20,
                          color: Color(0xFFCCFF00),
                          fontWeight: FontWeight.w900)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String id, IconData icon, String label) {
    final selected = _paymentMethod == id;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _paymentMethod = id),
        child: Container(
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF1A2A0A) : const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color:
                  selected ? const Color(0xFFCCFF00) : const Color(0xFF2A2A2A),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  color: selected
                      ? const Color(0xFFCCFF00)
                      : const Color(0xFF666666),
                  size: 18),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: selected
                        ? const Color(0xFFCCFF00)
                        : const Color(0xFF777777),
                    letterSpacing: 1.5,
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
          fontSize: 11,
          color: Color(0xFF888888),
          letterSpacing: 2.5,
          fontWeight: FontWeight.w700),
    );
  }

  Widget _buildField(String label, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 9,
                  color: Color(0xFF777777),
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(hintText: hint),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 11, color: Color(0xFF777777), letterSpacing: 1.5)),
        Text(value,
            style: TextStyle(
                fontSize: 13,
                color: value == 'FREE' ? const Color(0xFFCCFF00) : Colors.white,
                fontWeight: FontWeight.w600)),
      ],
    );
  }

  void _showFillFirstSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fill first',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600)),
        backgroundColor: Color(0xFFCC0000),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(16),
      ),
    );
  }

  void _showOrderConfirmation(CartProvider cart) {
    final orderProvider = context.read<OrderProvider>();

    // Generate a unique order ID
    final now = DateTime.now();
    final orderId = '#ORD${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';

    // Create the order
    orderProvider.addOrder(Order(
      id: orderId,
      date: now,
      items: cart.items,
      total: cart.total,
      status: 'Processing',
      shippingName: _nameCtrl.text.trim(),
      shippingAddress:
          '${_address1Ctrl.text.trim()}, ${_cityCtrl.text.trim()}, ${_zipCtrl.text.trim()}, ${_countryCtrl.text.trim()}',
      paymentMethod: _paymentMethod,
    ));

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111111),
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                color: Color(0xFF1A2A0A),
                shape: BoxShape.circle,
              ),
              child:
                  const Icon(Icons.check, color: Color(0xFFCCFF00), size: 28),
            ),
            const SizedBox(height: 16),
            const Text('ORDER CONFIRMED!',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 2)),
            const SizedBox(height: 8),
            const Text(
              'Your order has been placed.\nEstimated delivery: 2-3 business days.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 13, color: Color(0xFF777777), height: 1.5),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  cart.clear();
                  Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                },
                child: const Text('BACK TO HOME',
                    style: TextStyle(
                        fontWeight: FontWeight.w900, letterSpacing: 2)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
