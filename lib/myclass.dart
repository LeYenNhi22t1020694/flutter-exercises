import 'package:flutter/material.dart';

class MyClass extends StatelessWidget {
  const MyClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }
}

final List<Map<String, dynamic>> subjects = [
  {
    "name": "XML và ứng dụng - Nhóm 1",
    "code": "2025-2026.1.TIN4583.001",
    "students": 58,
    "image":
        'https://images.unsplash.com/photo-1496715976403-7e36dc43f17b?q=80&w=870&auto=format&fit=crop'
  },
  {
    "name": "Lập trình ứng dụng cho các thiết bị di động",
    "code": "2025-2026.1.TIN4TIN4403.006",
    "students": 55,
    "image":
        'https://images.unsplash.com/photo-1503455637927-730bce8583c0?q=80&w=870&auto=format&fit=crop'
  },
  {
    "name": "Lập trình ứng dụng cho các thiết bị di động",
    "code": "2025-2026.1.TIN4TIN4403.005",
    "students": 52,
    "image":
        'https://plus.unsplash.com/premium_vector-1722950274237-580f74ace94a?q=80&w=774&auto=format&fit=crop'
  },
  {
    "name": "Lập trình ứng dụng cho các thiết bị di động",
    "code": "2025-2026.1.TIN4TIN4403.004",
    "students": 50,
    "image":
        'https://images.unsplash.com/photo-1519389950473-47ba0277781c?q=80&w=870&auto=format&fit=crop'
  },
  {
    "name": "Lập trình ứng dụng cho các thiết bị di động",
    "code": "2025-2026.1.TIN4TIN4403.003",
    "students": 52,
    "image":
        'https://images.unsplash.com/photo-1503455637927-730bce8583c0?q=80&w=870&auto=format&fit=crop'
  },
  {
    "name": "Đồ họa máy tính - Nhóm 3",
    "code": "2025-2026.1.TIN4675.004",
    "students": 59,
    "image":
        'https://plus.unsplash.com/premium_vector-1722950274237-580f74ace94a?q=80&w=774&auto=format&fit=crop'
  },
  {
    "name": "Toán rời rạc",
    "code": "2025-2026.1.TIN3023.012",
    "students": 57,
    "image":
        'https://images.unsplash.com/photo-1519389950473-47ba0277781c?q=80&w=870&auto=format&fit=crop'
  },
];

final List<Color> overlayColors = [
  Colors.black26,
  Colors.blue.withOpacity(0.25),
  Colors.green.withOpacity(0.25),
  Colors.orange.withOpacity(0.25),
  Colors.black45.withOpacity(0.25),
  Colors.blueAccent.withOpacity(0.25),
  Colors.grey.withOpacity(0.25),
];

Widget myBody() {
  return ListView.builder( //danh sách cuộn dài
    itemCount: subjects.length, // tổng ô
    itemBuilder: (context, index) { // xây dựng ô
      final subject = subjects[index];
      final overlayColor = overlayColors[index % overlayColors.length];
      return itemClassroom(
        subject["name"],
        subject["code"],
        subject["students"],
        subject["image"],
        overlayColor,
      );
    },
  );
}

// Ô môn học có ảnh nền và nút ba chấm ở góc trên phải
Widget itemClassroom(
    String name, String code, int students, String image, Color overlayColor) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    height: 120,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      image: DecorationImage(
        image: NetworkImage(image),
        fit: BoxFit.cover,
        colorFilter: ColorFilter.mode(overlayColor, BlendMode.darken),
      ),
      boxShadow: const [
        BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))
      ],
    ),
    child: Stack(
      children: [
        // 🔹 Lớp phủ đen mờ để chữ dễ đọc
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.black.withOpacity(0.35),
          ),
        ),

        // 🔹 Icon ba chấm ở góc trên bên phải
        Positioned(
          right: 4,
          top: 14,
          child: IconButton(
            icon: const Icon(Icons.more_horiz, color: Colors.white),
            onPressed: () {
              print("Bạn vừa bấm vào môn: $name");
            },
          ),
        ),

        // 🔹 Nội dung chữ
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8), // chừa khoảng dưới icon
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                code,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(), // đẩy học viên xuống cuối cùng
              Text(
                "$students học viên",
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
