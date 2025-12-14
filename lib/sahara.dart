import 'package:flutter/material.dart';

class SaharaPage extends StatelessWidget {
  const SaharaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 2 - Hoang mạc Sahara'),
      ),
      body: ListView(
        children: [
          // Ảnh lớn phía trên
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Image.network(
              'https://e.khoahoc.tv/photos/image/092012/19/samacsahara.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Nội dung
          Container(
            color: theme.colorScheme.surface,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + star
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Hoang Mạc Sahara',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Châu Phi',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 4),
                    const Text('41'),
                  ],
                ),

                const SizedBox(height: 20),

                // 3 nút Call / Route / Share
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    ActionItem(icon: Icons.call, label: 'Call'),
                    ActionItem(icon: Icons.alt_route, label: 'Route'),
                    ActionItem(icon: Icons.share, label: 'Share'),
                  ],
                ),

                const SizedBox(height: 20),

                // Mô tả
                const Text(
                  'Được bao bọc bởi biển Đại Tây Dương ở phía Tây, dãy núi Atlas '
                  'và Địa Trung Hải ở phía Bắc, Biển Đỏ (Hồng Hải) và Ai Cập ở phía Đông; '
                  'Sudan và thung lũng sông Niger ở phía Nam. '
                  'Điểm cao nhất trong sa mạc là đỉnh núi Emi Koussi với độ cao 3415 m '
                  'so với mực nước biển, thuộc dãy núi Tibesti phía Bắc nước Tchad.',
                  style: TextStyle(height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const ActionItem({
    Key? key,
    required this.icon,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
