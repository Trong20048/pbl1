import 'package:flutter/material.dart';
import '../pages/vitamin_khoang_chat_page.dart'; // import màn hình mới

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: const Color(0xFF0054A6),
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    '0963653813',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('0 điểm thưởng', style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ),

            // Danh mục menu
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildMenuItem(
                    icon: Icons.notifications,
                    title: 'Thông báo',
                    trailing: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: const Text('5', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  ),
                  const Divider(),

                  // Thực phẩm chức năng
                  ExpansionTile(
                    leading: const Icon(Icons.local_hospital, color: Color(0xFF0054A6)),
                    title: const Text('Thực phẩm chức năng',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                    childrenPadding: const EdgeInsets.only(left: 40, bottom: 8),
                    children: [
                      // Đây là mục Vitamin & Khoáng chất có Navigation
                      ListTile(
                        title: const Text('Vitamin & Khoáng chất', style: TextStyle(fontSize: 14)),
                        dense: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const VitaminKhoangChatPage()),
                          );
                        },
                      ),
                      // Các mục khác chỉ hiển thị
                      ...[
                        'Sinh lý - Nội tiết tố',
                        'Cải thiện tăng cường chức năng',
                        'Hỗ trợ điều trị',
                        'Hỗ trợ tiêu hóa',
                        'Thần kinh não',
                        'Hỗ trợ làm đẹp',
                        'Sức khỏe tim mạch',
                        'Dinh dưỡng'
                      ].map((item) => ListTile(
                            title: Text(item, style: const TextStyle(fontSize: 14)),
                            dense: true,
                            onTap: () {},
                          ))
                    ],
                  ),

                  _buildExpansionMenu(
                    icon: Icons.clean_hands,
                    title: 'Dược mỹ phẩm',
                  ),
                  _buildExpansionMenu(icon: Icons.medical_services, title: 'Thuốc'),
                  _buildExpansionMenu(icon: Icons.health_and_safety, title: 'Chăm sóc cá nhân'),
                  _buildExpansionMenu(icon: Icons.devices, title: 'Thiết bị y tế'),
                  _buildExpansionMenu(icon: Icons.vaccines, title: 'Tiêm chủng'),
                  _buildExpansionMenu(icon: Icons.info, title: 'Bệnh'),
                  _buildExpansionMenu(icon: Icons.favorite, title: 'Bệnh & Góc sức khỏe'),
                  _buildExpansionMenu(icon: Icons.store, title: 'Hệ thống nhà thuốc'),
                ],
              ),
            ),

            // Hotline & Version
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: const [
                  Divider(),
                  Text('Hotline tư vấn: 1800 6928', style: TextStyle(color: Colors.blue)),
                  SizedBox(height: 5),
                  Text('Phiên bản: 4.1.2', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget con: 1 tile thường
  Widget _buildMenuItem({required IconData icon, required String title, Widget? trailing}) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF0054A6)),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: trailing,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      onTap: () {},
    );
  }

  // Widget con: 1 expansion menu (các mục còn lại)
  Widget _buildExpansionMenu({required IconData icon, required String title, List<String>? children}) {
    return ExpansionTile(
      leading: Icon(icon, color: const Color(0xFF0054A6)),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      childrenPadding: const EdgeInsets.only(left: 40, bottom: 8),
      children: children != null
          ? children
              .map((item) => ListTile(
                    title: Text(item, style: const TextStyle(fontSize: 14)),
                    dense: true,
                    onTap: () {},
                  ))
              .toList()
          : [],
    );
  }
}
