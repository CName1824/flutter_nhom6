import 'dart:math';
import 'package:flutter/material.dart';

class MyColor extends StatefulWidget {
  const MyColor({super.key});

  @override
  State<MyColor> createState() => _MyColorState();
}

class _MyColorState extends State<MyColor> {
  Color _bgColor = Colors.purple;
  String _colorName = 'Purple';

  final List<Map<String, dynamic>> _colors = [
    {'color': Colors.red, 'name': 'Red'},
    {'color': Colors.blue, 'name': 'Blue'},
    {'color': Colors.green, 'name': 'Green'},
    {'color': Colors.yellow, 'name': 'Yellow'},
    {'color': Colors.orange, 'name': 'Orange'},
    {'color': Colors.purple, 'name': 'Purple'},
  ];

  final Random _rand = Random();

  void _pickRandomColor() {
    final item = _colors[_rand.nextInt(_colors.length)];
    setState(() {
      _bgColor = item['color'] as Color;
      _colorName = item['name'] as String;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool useDarkText = ThemeData.estimateBrightnessForColor(_bgColor) == Brightness.light;

    return Scaffold(
      appBar: AppBar(title: const Text('My Color'), backgroundColor: Colors.green),
      body: Container(
        color: _bgColor,
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('This is my color page', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Text(
              _colorName,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: useDarkText ? Colors.black : Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                backgroundColor: Theme.of(context).colorScheme.surface,
                foregroundColor: Theme.of(context).colorScheme.onSurface,
                elevation: 4,
              ),
              onPressed: _pickRandomColor,
              child: const Text('Random Color'),
            ),
          ],
        ),
      ),
    );
  }
}

