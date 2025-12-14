import 'dart:math';
import 'package:flutter/material.dart';

class DoiMauPage extends StatefulWidget {
  const DoiMauPage({super.key});

  @override
  State<DoiMauPage> createState() => _DoiMauPageState();
}

class _DoiMauPageState extends State<DoiMauPage> {
  final Random _random = Random();

  /// Danh sách màu CƠ BẢN (KHÔNG TRẮNG – ĐEN)
  final List<Map<String, dynamic>> _basicColors = [
    {'color': Colors.red, 'name': 'Đỏ'},
    {'color': Colors.green, 'name': 'Xanh lá'},
    {'color': Colors.blue, 'name': 'Xanh dương'},
    {'color': Colors.yellow, 'name': 'Vàng'},
    {'color': Colors.orange, 'name': 'Cam'},
    {'color': Colors.purple, 'name': 'Tím'},
  ];

  late Color _backgroundColor;
  late String _colorName;

  @override
  void initState() {
    super.initState();
    _backgroundColor = Colors.purple;
    _colorName = 'Tím';
  }

  /// Random màu cơ bản
  void _changeColor() {
    Map<String, dynamic> newColor;

    do {
      newColor = _basicColors[_random.nextInt(_basicColors.length)];
    } while (newColor['color'] == _backgroundColor);

    setState(() {
      _backgroundColor = newColor['color'];
      _colorName = newColor['name'];
    });
  }

  /// Reset về tím
  void _resetColor() {
    setState(() {
      _backgroundColor = Colors.purple;
      _colorName = 'Tím';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ứng dụng Đổi màu nền'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: _backgroundColor,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Màu hiện tại',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                _colorName,
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _changeColor,
                    icon: const Icon(Icons.color_lens),
                    label: const Text('Đổi màu'),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: _resetColor,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Đặt lại'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
