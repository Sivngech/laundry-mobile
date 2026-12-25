
import 'package:flutter/material.dart';

class ServiceDetailScreen extends StatefulWidget {
  final String serviceName;

  const ServiceDetailScreen({
    super.key,
    required this.serviceName,
  });

  @override
  State<ServiceDetailScreen> createState() =>
      _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  final TextEditingController noteController = TextEditingController();

  final Map<String, int> quantities = {};

  late List<Map<String, dynamic>> items;

  @override
  void initState() {
    super.initState();
    items = _getItems();
  }

  List<Map<String, dynamic>> _getItems() {
    switch (widget.serviceName) {
      case 'Dry cleaning':
        return [
          {'name': 'Suit/ Dress/ Gown', 'price': 7.0},
          {'name': 'Jeans & Trousers', 'price': 10.0},
          {'name': 'Leather jacket', 'price': 35.0},
          {'name': 'Wedding dress', 'price': 50.0},
        ];

      case 'Wash & Fold':
        return [
          {'name': 'T-shirt', 'price': 0.25},
          {'name': 'Shirt', 'price': 0.50},
          {'name': 'Trousers', 'price': 0.75},
          {'name': 'Bedsheet', 'price': 2.0},
          {'name': 'Blanket', 'price': 4.0},
        ];

      case 'Ironing':
        return [
          {'name': 'T-shirt', 'price': 1.50},
          {'name': 'Shirt', 'price': 2.0},
          {'name': 'Trousers', 'price': 2.50},
          {'name': 'Dress', 'price': 3.0},
        ];

      case 'Express':
      case 'Express service':
        return [
          {'name': 'T-shirt', 'price': 1.50},
          {'name': 'Shirt', 'price': 2.0},
          {'name': 'Trousers', 'price': 2.50},
          {'name': 'Dress', 'price': 3.0},
        ];

      default:
        return [
          {'name': 'T-shirt', 'price': 1.0},
          {'name': 'Shirt', 'price': 2.0},
          {'name': 'Trousers', 'price': 2.50},
        ];
    }
  }

  String get serviceDescription {
    switch (widget.serviceName) {
      case 'Dry cleaning':
        return 'Professional solvent care for your finest garments.';
      case 'Wash & Fold':
        return 'Everyday laundry, washed, dried and neatly folded.';
      case 'Ironing':
        return 'Steam pressed, crisp finish, neatly hung or folded.';
      case 'Express':
      case 'Express service':
        return 'Ultra-fast turnaround for urgent laundry.';
      default:
        return 'Professional laundry care for your clothes.';
    }
  }

  String get deliveryTime {
    switch (widget.serviceName) {
      case 'Wash & Fold':
        return '24 hrs';
      case 'Express':
      case 'Express service':
        return '6 hrs';
      default:
        return '48 hrs';
    }
  }

  int get totalItems {
    return quantities.values.fold(0, (sum, quantity) => sum + quantity);
  }

  double get totalPrice {
    double total = 0;

    for (final item in items) {
      final quantity = quantities[item['name']] ?? 0;
      total += item['price'] * quantity;
    }

    if (widget.serviceName == 'Express' ||
        widget.serviceName == 'Express service') {
      if (totalItems > 0) {
        total += 3;
      }
    }

    return total;
  }

  void _updateQuantity(String name, int change) {
    setState(() {
      final current = quantities[name] ?? 0;
      final updated = current + change;

      if (updated <= 0) {
        quantities.remove(name);
      } else {
        quantities[name] = updated;
      }
    });
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(15, 16, 15, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAboutService(),

                  const SizedBox(height: 15),

                  const Text(
                    'Select items',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  _buildItemList(),

                  const SizedBox(height: 15),

                  _buildSpecialNote(),
                ],
              ),
            ),
          ),

          _buildBottomOrder(),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 280,
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 5,
        20,
        15,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF1740D0),
            Color(0xFF2455E8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Khmer Laundry Service',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            widget.serviceName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            serviceDescription,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),

          const Spacer(),

          Row(
            children: [
              _infoBox('FROM', '\$${items.first['price']}', 'per item'),
              const SizedBox(width: 7),
              _infoBox('READY IN', deliveryTime, 'guaranteed'),
              const SizedBox(width: 7),
              _infoBox('RATING', '4.9 ★', '2.4k reviews'),
              const SizedBox(width: 7),
              _infoBox('ORDER', '12k+', 'Complete'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoBox(String title, String value, String subtitle) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 3,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.16),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 9,
              ),
            ),
            const SizedBox(height: 5),
            FittedBox(
              child: Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              maxLines: 1,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ABOUT SERVICE
  Widget _buildAboutService() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3F5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About this service',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            serviceDescription,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // ITEM LIST
  Widget _buildItemList() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E5E5)),
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final quantity = quantities[item['name']] ?? 0;

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 12,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['name'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '\$${(item['price'] as double).toStringAsFixed(2)} / pc',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                _quantityButton(
                  icon: Icons.remove,
                  enabled: quantity > 0,
                  onTap: () => _updateQuantity(item['name'], -1),
                ),

                SizedBox(
                  width: 36,
                  child: Center(
                    child: Text(
                      '$quantity',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),

                _quantityButton(
                  icon: Icons.add,
                  enabled: true,
                  isAdd: true,
                  onTap: () => _updateQuantity(item['name'], 1),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _quantityButton({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
    bool isAdd = false,
  }) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isAdd
              ? const Color(0xFF55BFF0)
              : const Color(0xFFF1F3F5),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 19,
          color: isAdd
              ? Colors.white
              : enabled
                  ? Colors.black54
                  : Colors.grey,
        ),
      ),
    );
  }

  // SPECIAL NOTE
  Widget _buildSpecialNote() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFF55BFF0),
          width: 1.3,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextField(
        controller: noteController,
        maxLines: 2,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: 'Weight & special note',
          hintText: 'e.g. delicate fabric, no starch (optional)',
          hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
          labelStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  // BOTTOM ORDER SUMMARY
  Widget _buildBottomOrder() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 25),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E5E5)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$totalItems items selected',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
              Text(
                '\$${totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          SizedBox(
            width: double.infinity,
            height: 49,
            child: ElevatedButton(
              onPressed: totalItems == 0
                  ? null
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Items selected! Next: confirm your order.',
                          ),
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF55BFF0),
                disabledBackgroundColor: const Color(0xFFD9DEE8),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.grey,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                totalItems == 0
                    ? 'Select at least 1 item'
                    : 'Continue',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
