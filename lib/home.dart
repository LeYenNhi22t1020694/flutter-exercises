import 'package:flutter/material.dart';

import 'baidau.dart';
import 'sahara.dart';
import 'bookinglistpage.dart';
import 'counterapp.dart';
import 'doimau.dart';
import 'time.dart';
import 'loginpagee.dart';
import 'registerpage.dart';
import 'my_product.dart';
import 'news_list.dart';
import 'login_profile.dart';

class ExercisesHomePage extends StatelessWidget {
  const ExercisesHomePage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.pop(context); // đóng Drawer
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // icon dấu chấm đen to
  Widget dotIcon() {
    return const Icon(
      Icons.circle,
      size: 14,
      color: Colors.black,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập Flutter'),
        backgroundColor: Colors.blue,
        actions: const [
          Row(
            children: [
              Icon(Icons.person, color: Colors.white),
              SizedBox(width: 6),
              Text(
                'Lê Yến Nhi',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 12),
            ],
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
                ),
              ),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Danh sách bài tập',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // ===== BASIC =====
            ListTile(
              leading: dotIcon(),
              title: const Text('Bài đầu'),
              onTap: () => _open(context, const BaiDauPage()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('Hoang mạc Sahara'),
              onTap: () => _open(context, const SaharaPage()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('Đặt phòng khách sạn'),
              onTap: () => _open(context, const BookingListPage()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('Đổi màu nền'),
              onTap: () => _open(context, const DoiMauPage()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('Ứng dụng đếm số'),
              onTap: () => _open(context, const CounterApp()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('Bộ đếm thời gian'),
              onTap: () => _open(context, const CountdownTimerApp()),
            ),

            const Divider(),

            // ===== FORM =====
            ListTile(
              leading: dotIcon(),
              title: const Text('Form đăng nhập'),
              onTap: () => _open(context, const LoginPagee()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('Form đăng ký'),
              onTap: () => _open(context, const RegisterPage()),
            ),

            const Divider(),

            // ===== API =====
            ListTile(
              leading: dotIcon(),
              title: const Text('Danh sách sản phẩm (API)'),
              onTap: () => _open(context, const MyProduct()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('News – Danh sách & chi tiết'),
              onTap: () => _open(context, const NewsListScreen()),
            ),
            ListTile(
              leading: dotIcon(),
              title: const Text('Login → Profile (API)'),
              onTap: () => _open(context, const LoginProfilePage()),
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          'Chọn bài ở thanh menu',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
