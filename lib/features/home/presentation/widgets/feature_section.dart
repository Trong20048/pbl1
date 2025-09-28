import 'package:flutter/material.dart';

class FeatureSection extends StatelessWidget {
  const FeatureSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Banner nhỏ
        Container(
          height: 120,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(child: Text('Banner quảng cáo')),
        ),
        const SizedBox(height: 10),
        // Grid chức năng
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              _FeatureItem(icon: Icons.local_pharmacy, label: 'Dược sĩ tư vấn'),
              _FeatureItem(icon: Icons.local_hospital, label: 'Khám bệnh online'),
              _FeatureItem(icon: Icons.recommend, label: 'Sản phẩm hot'),
              _FeatureItem(icon: Icons.delivery_dining, label: 'Giao hàng'),
            ],
          ),
        )
      ],
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.blue[50],
          child: Icon(icon, color: Colors.blue),
        ),
        const SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
