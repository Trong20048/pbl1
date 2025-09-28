import 'package:flutter/material.dart';
import '../widgets/banner_slider.dart';
import '../widgets/menu_section.dart';
import '../widgets/product_carousel.dart';
import '../widgets/feature_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/side_menu.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      drawer: const SideMenu(), // Drawer sẽ hiện ra khi nhấn
      appBar: AppBar(
        backgroundColor: const Color(0xFF0054A6),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer(); // mở drawer
            },
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Tìm tên thuốc, bệnh lý, TPCN...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            IconButton(
              icon: const Icon(Icons.shopping_cart_outlined),
              onPressed: () {},
            ),
          ],
        ),
        toolbarHeight: 70,
      ),

      // BODY
      body: SingleChildScrollView(
        child: Column(
          children: const [
            BannerSlider(),
            SizedBox(height: 10),
            MenuSection(),
            SizedBox(height: 10),
            ProductCarousel(title: 'Giờ vàng giá tốt'),
            SizedBox(height: 10),
            FeatureSection(), // Banner nhỏ + chức năng
            SizedBox(height: 10),
            ProductCarousel(title: 'Sản phẩm đề xuất'),
            SizedBox(height: 10),
            FooterSection(),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(
              icon: Icon(Icons.card_giftcard), label: 'Điểm thưởng'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Tư vấn'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Giỏ hàng'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Tài khoản'),
        ],
      ),
    );
  }
}
