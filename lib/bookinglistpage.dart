import 'package:flutter/material.dart';

class BookingListPage extends StatelessWidget {
  const BookingListPage({super.key});

  @override
  Widget build(BuildContext context) {
    const double headerH = 56;
    const double toolsH = 56;

    return Scaffold(
      body: Stack(
        children: [
          // P1 + P2 + P3
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // P1: Header
              Container(height: headerH, color: const Color(0xFF003580)),

              // P2: Thanh công cụ
              Container(
                height: toolsH,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1F000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: const [
                    _ToolItem(icon: Icons.import_export, label: 'Sắp xếp'),
                    VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: Color(0xFFE0E0E0),
                    ),
                    _ToolItem(icon: Icons.tune, label: 'Lọc'),
                    VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: Color(0xFFE0E0E0),
                    ),
                    _ToolItem(icon: Icons.map_outlined, label: 'Bản đồ'),
                  ],
                ),
              ),

              // P3: Danh sách
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  children: [
                    const Text(
                      '757 chỗ nghỉ',
                      style: TextStyle(fontSize: 12, color: Color(0xFF757575)),
                    ),
                    const SizedBox(height: 10),

                    // ---- aNhill Boutique (có 5 sao)
                    const _PlaceItem(
                      imageAsset: 'assets/anhill.jpg',
                      showBreakfast: true,
                      title: 'aNhill Boutique',
                      stars: 5,
                      rating: '9,5',
                      ratingText: 'Xuất sắc · 95 đánh giá',
                      locationText: 'Huế · Cách bạn 0,6km',
                      rightInfo1: '1 suite riêng tư: 1 giường',
                      price: 'US\$109',
                      taxText: 'Đã bao gồm thuế và phí',
                    ),

                    const SizedBox(height: 12),
                    const Divider(color: Color(0xFFE0E0E0), thickness: 1),
                    const SizedBox(height: 12),

                    // ---- An Nam (0 sao)
                    const _PlaceItem(
                      imageAsset: 'assets/annam.jpg',
                      showBreakfast: true,
                      title: 'An Nam Hue Boutique',
                      stars: 0,
                      rating: '9,2',
                      ratingText: 'Tuyệt hảo · 34 đánh giá',
                      locationText: 'Cư Chinh · Cách bạn 0,9km',
                      rightInfo1: '1 phòng khách sạn: 1 giường',
                      price: 'US\$20',
                      taxText: 'Đã bao gồm thuế và phí',
                    ),

                    const SizedBox(height: 12),
                    const Divider(color: Color(0xFFE0E0E0), thickness: 1),
                    const SizedBox(height: 12),

                    // ---- Jade Hill (0 sao)
                    const _PlaceItem(
                      imageAsset: 'assets/jade.jpg',
                      showBreakfast: false,
                      title: 'Huế Jade Hill Villa',
                      stars: 0,
                      rating: '8,0',
                      ratingText: 'Rất tốt · 1 đánh giá',
                      locationText: 'Cư Chinh · Cách bạn 1,3km',
                      rightInfo1: '1 biệt thự nguyên căn – 1.000 m²',
                      price: 'US\$285',
                      taxText: 'Đã bao gồm thuế và phí',
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Phần A: khung vàng nền xám
          Positioned(
            left: 12,
            right: 12,
            top: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFFC107), width: 2),
              ),
              child: Row(
                children: const [
                  Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 18,
                    color: Colors.black87,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Xung quanh vị trí hiện tại',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    '23 thg 10 - 24 thg 10',
                    style: TextStyle(fontSize: 13, color: Color(0xFF757575)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== Widget con =====

class _ToolItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ToolItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: Colors.black87),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceItem extends StatelessWidget {
  final String imageAsset;
  final bool showBreakfast;
  final String title;
  final int stars; // 👈 kiểm soát sao
  final String rating;
  final String ratingText;
  final String locationText;
  final String rightInfo1;
  final String price;
  final String taxText;

  const _PlaceItem({
    required this.imageAsset,
    required this.showBreakfast,
    required this.title,
    required this.stars,
    required this.rating,
    required this.ratingText,
    required this.locationText,
    required this.rightInfo1,
    required this.price,
    required this.taxText,
  });

  @override
  Widget build(BuildContext context) {
    final double screenW = MediaQuery.of(context).size.width;
    final double imageW = screenW * 0.36;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 150, maxHeight: 190),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Ảnh
          SizedBox(
            width: imageW,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(imageAsset, fit: BoxFit.cover),
                  ),
                ),
                if (showBreakfast)
                  Positioned(
                    left: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Bao bữa sáng',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Nội dung
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tên + tim
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.favorite_border_rounded, size: 20),
                  ],
                ),
                const SizedBox(height: 6),

                // Sao vàng — chỉ hiển thị nếu stars > 0
                if (stars > 0)
                  Row(
                    children: List.generate(
                      stars,
                      (i) => const Icon(
                        Icons.star_rate_rounded,
                        size: 16,
                        color: Color(0xFFFFC107),
                      ),
                    ),
                  ),
                if (stars > 0) const SizedBox(height: 6),

                // Đánh giá
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1565C0),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        rating,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        ratingText,
                        style: const TextStyle(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Địa điểm
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 16, color: Color(0xFF757575)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        locationText,
                        style: const TextStyle(
                            color: Color(0xFF757575), fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    rightInfo1,
                    style: const TextStyle(fontSize: 12),
                    textAlign: TextAlign.right,
                  ),
                ),
                const SizedBox(height: 2),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    price,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
                const SizedBox(height: 2),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    taxText,
                    style: const TextStyle(
                      color: Color(0xFF757575),
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
