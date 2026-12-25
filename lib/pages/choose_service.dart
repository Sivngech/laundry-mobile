
import 'package:flutter/material.dart';
import 'service_detail.dart';
class ChooseServiceScreen extends StatelessWidget {
  const ChooseServiceScreen({super.key});

  static const Color primaryBlue = Color(0xFF55BFF0);
  static const Color darkBlue = Color(0xFF0795BD);

  // Shared with the search on HomeScreen
  static const List<Map<String, dynamic>> services = [
    {
      'name': 'Dry cleaning',
      'description': 'Steam pressed, crisp finish for formal wear',
      'price': '\$7 up / pc',
      'duration': '48 hrs',
      'icon': Icons.checkroom_outlined,
      'color': Color(0xFFE5F5FC),
      'durationColor': Color(0xFFE5F5FC),
      'textColor': Color(0xFF0795BD),
    },
    {
      'name': 'Wash & Fold',
      'description': 'Everyday laundry, washed, dried and neatly folded',
      'price': '\$0.25 up / pc',
      'duration': '24 hrs',
      'icon': Icons.checkroom,
      'color': Color(0xFFE5F5FC),
      'durationColor': Color(0xFFE3F5EA),
      'textColor': Color(0xFF0795BD),
    },
    {
      'name': 'Ironing',
      'description': 'Steam pressed, crisp finish, neatly hung or folded',
      'price': '\$1.50 up / pc',
      'duration': '48 hrs',
      'icon': Icons.iron_outlined,
      'color': Color(0xFFE5F5FC),
      'durationColor': Color(0xFFE5F5FC),
      'textColor': Color(0xFF0795BD),
    },
    {
      'name': 'Express',
      'description': 'Ultra-fast turnaround for urgent laundry',
      'price': '\$1.50 / pc + \$3',
      'duration': '6 hrs',
      'icon': Icons.local_shipping_outlined,
      'color': Color(0xFFE5F5FC),
      'durationColor': Color(0xFFFFF2D9),
      'textColor': Color(0xFF0795BD),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          _buildHeader(context),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
              itemCount: services.length,
              itemBuilder: (context, index) {
                final service = services[index];

                return _buildServiceCard(

                  context,
                  service,
                );
              },
            ),
          ),
        ],
      ),
    );
  }



  // HEADER
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 20,
        20,
        28,
      ),
      decoration: const BoxDecoration(
        color: primaryBlue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back,
              color: Color(0xFF075078),
              size: 27,
            ),
          ),

          const SizedBox(width: 8),

          const Text(
            'Choose a service',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF102B45),
            ),
          ),
        ],
      ),
    );
  }

  // SERVICE CARD
  Widget _buildServiceCard(
    BuildContext context,
    Map<String, dynamic> service,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFE5E7E8),
          width: 1.2,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ServiceDetailScreen(
            serviceName: service['name'],
          ),
        ),
      );
        },
        child: Row(
          children: [
            // SERVICE ICON
            Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                color: service['color'],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                service['icon'],
                color: darkBlue,
                size: 43,
              ),
            ),

            const SizedBox(width: 18),

            // SERVICE INFORMATION
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service['name'],
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF172033),
                    ),
                  ),

                  const SizedBox(height: 7),

                  Text(
                    service['description'],
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: Color(0xFF9299A5),
                    ),
                  ),

                  const SizedBox(height: 9),

                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        service['price'],
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: darkBlue,
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: service['durationColor'],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          service['duration'],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: service['name'] == 'Express'
                                ? const Color(0xFFE5A52D)
                                : const Color(0xFF159BBD),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            const Icon(
              Icons.chevron_right,
              color: Color(0xFF9299A5),
              size: 29,
            ),
          ],
        ),
      ),
    );
  }
}
