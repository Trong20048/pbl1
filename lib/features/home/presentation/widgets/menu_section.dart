import 'package:flutter/material.dart';

class MenuSection extends StatelessWidget {
  const MenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'icon': Icons.medical_services, 'label': 'Cần mua thuốc'},
      {'icon': Icons.receipt_long, 'label': 'Đơn thuốc'},
      {'icon': Icons.vaccines, 'label': 'Tiêm Vắc xin'},
      {'icon': Icons.health_and_safety, 'label': 'Kiểm tra sức khỏe'},
      {'icon': Icons.store, 'label': 'Tìm nhà thuốc'},
      {'icon': Icons.local_offer, 'label': 'Khuyến mãi'},
      {'icon': Icons.camera, 'label': 'AR Camera'},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          return Container(
            width: 80,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue[50],
                  child: Icon(menuItems[index]['icon'] as IconData,
                      color: Colors.blue),
                ),
                const SizedBox(height: 5),
                Text(
                  menuItems[index]['label'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
