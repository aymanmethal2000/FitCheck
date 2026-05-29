import 'package:flutter/material.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  List<bool> expandedItems = [false, false, false, false, false];

  final List<Map<String, String>> faqs = [
    {
      'question': 'How do I track my order?',
      'answer':
          'You can track your order by going to "My Orders" in your profile. Each order shows real-time tracking information and estimated delivery date.',
    },
    {
      'question': 'What is your return policy?',
      'answer':
          'We offer 30 days returns from the date of purchase. Items must be unworn and in original condition with tags attached. Free returns available on most items.',
    },
    {
      'question': 'How long does shipping take?',
      'answer':
          'Standard shipping typically takes 5-7 business days. Express shipping is available for 2-3 business days delivery. International orders may take 10-15 business days.',
    },
    {
      'question': 'Can I modify or cancel my order?',
      'answer':
          'Orders can be modified or cancelled within 2 hours of purchase. After that, the order enters our fulfillment process and cannot be changed. Contact support for assistance.',
    },
    {
      'question': 'Do you offer international shipping?',
      'answer':
          'Yes, we ship to most countries worldwide. Shipping costs and delivery times vary by location. Additional customs fees may apply depending on your country.',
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
          'HELP CENTER',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: Color(0xFFCCFF00),
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick Help Options
              _buildQuickHelpOption(
                icon: Icons.mail_outline,
                title: 'Email Us',
                subtitle: 'support@fitcheck.com',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Opening email client...'),
                      backgroundColor: Color(0xFFCCFF00),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _buildQuickHelpOption(
                icon: Icons.phone_outlined,
                title: 'Call Us',
                subtitle: '+1 (555) 123-FITCHECK',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Opening phone dialer...'),
                      backgroundColor: Color(0xFFCCFF00),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _buildQuickHelpOption(
                icon: Icons.chat_bubble_outline,
                title: 'Live Chat',
                subtitle: 'Chat with our support team',
                onTap: () {
                  _showLiveChat();
                },
              ),
              const SizedBox(height: 24),
              // FAQ Section
              Text(
                'FREQUENTLY ASKED QUESTIONS',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFFCCFF00),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              ..._buildFAQItems(),
              const SizedBox(height: 24),
              // Help Categories
              Text(
                'HELP CATEGORIES',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFFCCFF00),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              _buildHelpCategory(
                icon: Icons.shopping_cart_outlined,
                title: 'Orders & Shipping',
                items: [
                  'How to place an order',
                  'Track your shipment',
                  'Shipping costs and times',
                  'Bulk orders',
                ],
              ),
              const SizedBox(height: 12),
              _buildHelpCategory(
                icon: Icons.reply_outlined,
                title: 'Returns & Refunds',
                items: [
                  'Return process',
                  'Refund status',
                  'Exchange policy',
                  'Damaged items',
                ],
              ),
              const SizedBox(height: 12),
              _buildHelpCategory(
                icon: Icons.security_outlined,
                title: 'Account & Security',
                items: [
                  'Reset password',
                  'Update profile',
                  'Payment methods',
                  'Security tips',
                ],
              ),
              const SizedBox(height: 12),
              _buildHelpCategory(
                icon: Icons.local_offer_outlined,
                title: 'Promotions & Rewards',
                items: [
                  'Discount codes',
                  'Loyalty program',
                  'VIP membership',
                  'Special offers',
                ],
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickHelpOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF1E1E1E)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, color: const Color(0xFFCCFF00), size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF888888),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: Color(0xFF444444), size: 14),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFAQItems() {
    return List.generate(faqs.length, (index) {
      return Column(
        children: [
          _buildFAQItem(
            question: faqs[index]['question']!,
            answer: faqs[index]['answer']!,
            index: index,
          ),
          const SizedBox(height: 8),
        ],
      );
    });
  }

  Widget _buildFAQItem({
    required String question,
    required String answer,
    required int index,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1E1E1E)),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        leading: Icon(
          Icons.help_outline,
          color: const Color(0xFFCCFF00),
          size: 18,
        ),
        iconColor: const Color(0xFFCCFF00),
        collapsedIconColor: const Color(0xFF888888),
        backgroundColor: const Color(0xFF0A0A0A),
        collapsedBackgroundColor: const Color(0xFF111111),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              answer,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF888888),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpCategory({
    required IconData icon,
    required String title,
    required List<String> items,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1E1E1E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: const Color(0xFFCCFF00), size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...items.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 48),
                    child: Icon(Icons.arrow_forward_ios,
                        color: Color(0xFFCCFF00), size: 10),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  void _showLiveChat() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111111),
      builder: (context) => Container(
        height: 400,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'LIVE CHAT',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFCCFF00),
                    letterSpacing: 2,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  _buildChatMessage(
                    'Hi! How can we help you today?',
                    false,
                  ),
                  const SizedBox(height: 12),
                  _buildChatMessage(
                    'I need help with my order',
                    true,
                  ),
                  const SizedBox(height: 12),
                  _buildChatMessage(
                    'I\'d be happy to help! What\'s your order number?',
                    false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      hintStyle: const TextStyle(color: Color(0xFF666666)),
                      filled: true,
                      fillColor: const Color(0xFF1A1A1A),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(color: Color(0xFF1E1E1E)),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFFCCFF00),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.send, color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatMessage(String message, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xFFCCFF00) : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message,
          style: TextStyle(
            fontSize: 11,
            color: isUser ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}
