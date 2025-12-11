import 'package:flutter/material.dart';

class TangGiamSo extends StatefulWidget {
  const TangGiamSo({super.key});

  @override
  State<TangGiamSo> createState() => _TangGiamSoState();
}

class _TangGiamSoState extends State<TangGiamSo> {
  int _number = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Bộ đếm Số',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 13, 76, 128),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Số hiện tại là:',
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 8),
          Text(
            '$_number',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: _number > 0
                  ? Colors.green
                  : (_number < 0 ? Colors.red : Colors.black),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 105, 19, 13)),
                onPressed: () {
                  setState(() {
                    _number++;
                  });
                },
                child: const Text('Tăng',style:TextStyle(color: Colors.white) ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                onPressed: () {
                  setState(() {
                    _number = 0;
                  });
                },
                child: const Text('Đặt lại',style:TextStyle(color: Colors.white)),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {
                  setState(() {
                    _number--;
                  });
                },
                child: const Text('Giảm',style:TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}