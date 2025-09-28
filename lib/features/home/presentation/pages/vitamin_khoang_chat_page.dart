import 'package:flutter/material.dart';

class VitaminKhoangChatPage extends StatelessWidget {
  const VitaminKhoangChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC), // nền nhẹ nhàng
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Vitamin & Khoáng chất',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tabs trên
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    _TabButton(title: 'Thực phẩm chức năng', isActive: true),
                    _TabButton(title: 'Dược mỹ phẩm'),
                    _TabButton(title: 'Thuốc'),
                    _TabButton(title: 'Chăm sóc cá nhân'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Nhóm danh mục nhỏ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: const [
                  _CategoryCard(title: 'Bổ sung Canxi & Vitamin D'),
                  _CategoryCard(title: 'Vitamin tổng hợp'),
                  _CategoryCard(title: 'Dầu cá, Omega 3, DHA'),
                  _CategoryCard(title: 'Vitamin C các loại'),
                  _CategoryCard(title: 'Bổ sung Sắt & Axit Folic'),
                  _CategoryCard(title: 'Vitamin E các loại'),
                ],
              ),
            ),
            const SizedBox(height: 10),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Danh sách sản phẩm',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),

            // filter chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('Bán chạy'),
                    selected: true,
                    selectedColor: Colors.blue.shade50,
                    checkmarkColor: Colors.blue,
                    onSelected: (_) {},
                  ),
                  const SizedBox(width: 10),
                  FilterChip(
                    label: const Text('Giá thấp'),
                    selected: false,
                    onSelected: (_) {},
                  ),
                  const SizedBox(width: 10),
                  FilterChip(
                    label: const Text('Giá cao'),
                    selected: false,
                    onSelected: (_) {},
                  ),
                  const Spacer(),
                  // IconButton(
                  //   onPressed: () {},
                  //   icon: const Icon(Icons.filter_list, color: Colors.grey),
                  // ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Lưu ý: Thuốc kê đơn và một số sản phẩm sẽ cần được tư vấn từ dược sĩ',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),

            // Danh sách sản phẩm hiển thị theo GridView
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 cột
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.65, // gọn card
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return _ProductCard(
                    imageUrl: product['imageUrl']!,
                    name: product['name']!,
                    price: product['price']!,
                    desc: product['desc']!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String title;
  final bool isActive;
  const _TabButton({required this.title, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.blue.shade50 : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          color: isActive ? Colors.blue : Colors.black,
          fontSize: 14,
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;
  const _CategoryCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width - 48) / 2, // 2 cột
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 13),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String price;
  final String desc;
  const _ProductCard({
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05), // nhẹ hơn
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              price,
              style: TextStyle(
                color: Colors.blue.shade700,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Text(
              desc,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}

// ====== Dữ liệu mẫu cho sản phẩm ======
final List<Map<String, String>> products = [
  {
    'imageUrl': 'https://via.placeholder.com/150',
    'name': 'Vitamin C 500mg',
    'price': '120.000đ',
    'desc': 'Hỗ trợ tăng sức đề kháng',
  },
  {
    'imageUrl': 'https://via.placeholder.com/150',
    'name': 'Canxi + Vitamin D3',
    'price': '250.000đ',
    'desc': 'Bổ sung canxi cho xương chắc khỏe',
  },
  {
    'imageUrl': 'https://via.placeholder.com/150',
    'name': 'Vitamin tổng hợp A-Z',
    'price': '320.000đ',
    'desc': 'Bổ sung dinh dưỡng tổng thể',
  },
  {
    'imageUrl': 'https://via.placeholder.com/150',
    'name': 'Omega 3 DHA',
    'price': '150.000đ',
    'desc': 'Tốt cho tim mạch & não bộ',
  },
];
