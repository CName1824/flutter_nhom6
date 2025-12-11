
import 'dart:async';

import 'package:flutter/material.dart';

class DemNguocTime extends StatefulWidget {
  const DemNguocTime({super.key});

  @override
  State<DemNguocTime> createState() => _DemNguocTimeState();
}

class _DemNguocTimeState extends State<DemNguocTime> {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _remainingSeconds = 0;
  bool _isRunning = false;

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _start() {
    if (_isRunning) return;

    final input = int.tryParse(_controller.text.trim());
    if (input == null || input <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập số giây hợp lệ (> 0)')),
      );
      return;
    }

    setState(() {
      _remainingSeconds = input;
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
        if (!mounted) return;
        setState(() {
          _isRunning = false;
          _remainingSeconds = 0;
        });

        // Hiển thị hộp thoại khi hết giờ
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text("Hết giờ"),
            content: const Text('Hết thời gian.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _remainingSeconds = 0;
      _controller.clear();
    });
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = s.toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Bộ Đếm thời gian',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 6, 65, 113),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
            const Text(
              'Nhập số giây cần đếm',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'VD: 95',
              ),
              enabled: !_isRunning,
            ),
            const SizedBox(height: 16),
            Text(
              _formatTime(_remainingSeconds),
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isRunning ? null : _start,
                  child: const Text('Bắt đầu'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _reset,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                  child: const Text('Đặt lại'),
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