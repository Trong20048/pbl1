import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue[50],
      padding: const EdgeInsets.all(16),
      child: Column(
        children: const [
          Text(
            '© 2025 Nhà Thuốc Long Châu',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          SizedBox(height: 5),
          Text('Địa chỉ, số điện thoại, chính sách bảo mật...'),
        ],
      ),
    );
  }
}
